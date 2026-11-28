package stuntdb_test

import (
	"context"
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
