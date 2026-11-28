package stuntdb

import (
	"context"
	"fmt"

	"github.com/boringsql/stuntdb/facts"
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
