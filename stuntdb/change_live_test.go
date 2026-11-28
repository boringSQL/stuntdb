package stuntdb_test

import (
	"context"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/boringsql/stuntdb/internal/testpg"
)

func TestChangeApply(t *testing.T) {
	ctx := context.Background()
	db := created(t, open(t))
	if err := db.Load(ctx, labSchema(t)); err != nil {
		t.Fatal(err)
	}
	if err := db.Change().Apply(ctx, writeScript(t, "drop index orders_status_idx;\n")); err != nil {
		t.Fatal(err)
	}

	stunt := connect(t, db.Name())
	var exists bool
	if err := stunt.QueryRow("select exists (select 1 from pg_class where relname = 'orders_status_idx')").Scan(&exists); err != nil {
		t.Fatal(err)
	}
	if exists {
		t.Error("orders_status_idx survived the apply")
	}
}

func TestChangeApplyRejectsBadSQL(t *testing.T) {
	db := created(t, open(t))
	err := db.Change().Apply(context.Background(), writeScript(t, "nonsense;\n"))
	if err == nil || !strings.Contains(err.Error(), "syntax error") {
		t.Errorf("err = %v", err)
	}
}

func TestChangeApplyCmd(t *testing.T) {
	ctx := context.Background()
	db := created(t, open(t))
	if err := db.Load(ctx, []byte(`
create table schema_migrations(version text primary key);
insert into schema_migrations values ('0001');
create table orders(id bigint primary key, status text);
`)); err != nil {
		t.Fatal(err)
	}

	dir := t.TempDir()
	write(t, filepath.Join(dir, "Makefile"), `migrate:
	psql "$$DATABASE_URL" -q -v ON_ERROR_STOP=1 -f 0002.sql
`)
	write(t, filepath.Join(dir, "0002.sql"), `
create index orders_status_idx on orders(status);
insert into schema_migrations values ('0002');
`)
	if err := db.Change().ApplyCmd(ctx, fmt.Sprintf("make -C %q migrate", dir)); err != nil {
		t.Fatal(err)
	}

	stunt := connect(t, db.Name())
	rows, err := stunt.Query("select version from schema_migrations order by version")
	if err != nil {
		t.Fatal(err)
	}
	defer rows.Close()
	var versions []string
	for rows.Next() {
		var version string
		if err := rows.Scan(&version); err != nil {
			t.Fatal(err)
		}
		versions = append(versions, version)
	}
	if err := rows.Err(); err != nil {
		t.Fatal(err)
	}
	if got := strings.Join(versions, ","); got != "0001,0002" {
		t.Errorf("versions = %q", got)
	}

	var exists bool
	if err := stunt.QueryRow("select exists (select 1 from pg_class where relname = 'orders_status_idx')").Scan(&exists); err != nil {
		t.Fatal(err)
	}
	if !exists {
		t.Fatal("orders_status_idx is missing")
	}
}

func TestChangeApplyCmdFails(t *testing.T) {
	db := created(t, open(t))
	if err := db.Change().ApplyCmd(context.Background(), "exit 1"); err == nil {
		t.Fatal("a failing command did not stop the change")
	}
}

func write(t *testing.T, file, content string) {
	t.Helper()
	if err := os.WriteFile(file, []byte(content), 0o600); err != nil {
		t.Fatal(err)
	}
}

func TestChangeApplyReappliesStatistics(t *testing.T) {
	ctx := context.Background()
	db := created(t, open(t))
	if err := db.Load(ctx, labSchema(t)); err != nil {
		t.Fatal(err)
	}
	if _, err := db.Inject(ctx, labStats(t)); err != nil {
		t.Fatal(err)
	}

	change := db.Change()
	if err := change.Apply(ctx, writeScript(t, "drop index orders_status_idx;\n")); err != nil {
		t.Fatal(err)
	}
	if len(change.Skipped()) == 0 || change.Skipped()[0].Subject != "public.orders_status_idx" {
		t.Errorf("skipped = %v", change.Skipped())
	}

	stunt := connect(t, db.Name())
	rows, err := stunt.Query(`explain (format text)
		select id, tenant_id, total from orders
		where status = 'fraud_review'
		order by id`)
	if err != nil {
		t.Fatal(err)
	}
	defer rows.Close()
	var plan []string
	for rows.Next() {
		var line string
		if err := rows.Scan(&line); err != nil {
			t.Fatal(err)
		}
		plan = append(plan, line)
	}
	if err := rows.Err(); err != nil {
		t.Fatal(err)
	}
	if text := strings.Join(plan, "\n"); !strings.Contains(text, "Seq Scan on orders") {
		t.Errorf("fraud queue plan = %q", text)
	}

	var tableRows float64
	if err := stunt.QueryRow("select reltuples from pg_class where relname = 'orders'").Scan(&tableRows); err != nil {
		t.Fatal(err)
	}
	if tableRows != 2000000 {
		t.Errorf("orders has %v rows", tableRows)
	}
}

func TestChangeApplySizesNewIndex(t *testing.T) {
	ctx := context.Background()
	db := created(t, open(t))
	if err := db.Load(ctx, labSchema(t)); err != nil {
		t.Fatal(err)
	}
	if _, err := db.Inject(ctx, labStats(t)); err != nil {
		t.Fatal(err)
	}

	change := db.Change()
	if err := change.Apply(ctx, writeScript(t, "create index orders_total_idx on orders(total);\n")); err != nil {
		t.Fatal(err)
	}
	var sized bool
	for _, name := range change.Sized() {
		if name == "public.orders_total_idx" {
			sized = true
		}
	}
	if !sized {
		t.Errorf("sized = %v", change.Sized())
	}

	stunt := connect(t, db.Name())
	var pages int64
	var rows float64
	err := stunt.QueryRow("select relpages, reltuples from pg_class where relname = 'orders_total_idx'").Scan(&pages, &rows)
	if err != nil {
		t.Fatal(err)
	}
	if pages != 9766 || rows != 2000000 {
		t.Errorf("orders_total_idx = %d pages, %v rows", pages, rows)
	}
}

func writeScript(t *testing.T, script string) string {
	t.Helper()
	file := filepath.Join(t.TempDir(), "change.sql")
	if err := os.WriteFile(file, []byte(script), 0o600); err != nil {
		t.Fatal(err)
	}
	return file
}

func TestChangeSet(t *testing.T) {
	ctx := context.Background()
	db := created(t, open(t))
	if err := db.Change().Set(ctx, "work_mem", "8192"); err != nil {
		t.Fatal(err)
	}

	stunt := connect(t, db.Name())
	var got string
	if err := stunt.QueryRow("select setting from pg_settings where name = 'work_mem'").Scan(&got); err != nil {
		t.Fatal(err)
	}
	if got != "8192" {
		t.Errorf("work_mem = %q, want 8192", got)
	}
}

func TestChangeSetRejects(t *testing.T) {
	db := created(t, open(t))
	change := db.Change()

	t.Run("not a planner setting", func(t *testing.T) {
		err := change.Set(context.Background(), "search_path", "public")
		if err == nil || !strings.Contains(err.Error(), "not a planner setting") {
			t.Errorf("err = %v", err)
		}
	})

	t.Run("unknown to the server", func(t *testing.T) {
		if testpg.Major(t) >= 18 {
			t.Skip("every setting in the list exists here")
		}
		err := change.Set(context.Background(), "enable_self_join_elimination", "off")
		if err == nil || !strings.Contains(err.Error(), "unknown to this server") {
			t.Errorf("err = %v", err)
		}
	})
}
