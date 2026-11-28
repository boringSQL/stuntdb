package stuntdb_test

import (
	"context"
	"strings"
	"testing"

	"github.com/boringsql/stuntdb/internal/testpg"
)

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
