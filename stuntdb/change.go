package stuntdb

import (
	"context"
	"fmt"
	"os"

	"github.com/boringsql/stuntdb/facts"
	"github.com/boringsql/stuntdb/internal/psql"
)

// Change applies changes as the database owner.
type Change struct {
	db *Database
}

func (d *Database) Change() *Change {
	return &Change{db: d}
}

// Set sets a planner setting; unknown names are an error, not a skip.
func (c *Change) Set(ctx context.Context, name, value string) error {
	if !facts.IsPlannerSetting(name) {
		return fmt.Errorf("%q is not a planner setting", name)
	}
	skipped, err := c.db.Settings(ctx, map[string]string{name: value})
	if err != nil {
		return err
	}
	if len(skipped) > 0 {
		return fmt.Errorf("set %s: %s", skipped[0].Subject, skipped[0].Reason)
	}
	return nil
}

func (c *Change) Apply(ctx context.Context, file string) error {
	script, err := os.ReadFile(file)
	if err != nil {
		return err
	}
	tool, err := psql.Find()
	if err != nil {
		return err
	}
	if err := tool.Run(ctx, c.db.uri, script); err != nil {
		return fmt.Errorf("apply %s: %w", file, err)
	}
	return nil
}
