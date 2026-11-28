package stuntdb

import (
	"context"
	"database/sql"
	"fmt"
	"math"
	"os"
	"os/exec"
	"strings"

	"github.com/boringsql/stuntdb/facts"
	"github.com/boringsql/stuntdb/internal/psql"
)

// Change applies changes as the database owner.
type Change struct {
	db      *Database
	skipped []Skipped
	sized   []string
	unknown []string
}

func (d *Database) Change() *Change {
	return &Change{db: d}
}

func (c *Change) Skipped() []Skipped { return c.skipped }

func (c *Change) Sized() []string { return c.sized }

func (c *Change) Unknown() []string { return c.unknown }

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
	before, err := c.snapshot(ctx)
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
	return c.reapply(ctx, before)
}

func (c *Change) ApplyCmd(ctx context.Context, command string) error {
	before, err := c.snapshot(ctx)
	if err != nil {
		return err
	}
	cmd := exec.CommandContext(ctx, "/bin/sh", "-c", command)
	cmd.Stdin = os.Stdin
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr

	env := os.Environ()
	for i, entry := range env {
		if strings.HasPrefix(entry, "DATABASE_URL=") {
			env = append(env[:i], env[i+1:]...)
			break
		}
	}
	cmd.Env = append(env, "DATABASE_URL="+c.db.uri)

	if err := cmd.Run(); err != nil {
		return fmt.Errorf("apply command %q: %w", command, err)
	}
	return c.reapply(ctx, before)
}

type relation struct {
	schema string
	name   string
	kind   string
}

func (r relation) subject() string {
	return r.schema + "." + r.name
}

func relationList(ctx context.Context, db *sql.DB) ([]relation, error) {
	rows, err := db.QueryContext(ctx, query("relation-snapshot"))
	if err != nil {
		return nil, fmt.Errorf("listing relations: %w", err)
	}
	defer rows.Close()

	var relations []relation
	for rows.Next() {
		var rel relation
		if err := rows.Scan(&rel.schema, &rel.name, &rel.kind); err != nil {
			return nil, err
		}
		relations = append(relations, rel)
	}
	return relations, rows.Err()
}

func (c *Change) snapshot(ctx context.Context) (map[string]bool, error) {
	if len(c.db.stats) == 0 {
		return nil, nil
	}
	db, err := c.db.open(ctx)
	if err != nil {
		return nil, err
	}
	defer db.Close()

	relations, err := relationList(ctx, db)
	if err != nil {
		return nil, err
	}
	seen := map[string]bool{}
	for _, rel := range relations {
		seen[rel.subject()] = true
	}
	return seen, nil
}

func (c *Change) reapply(ctx context.Context, before map[string]bool) error {
	if len(c.db.stats) == 0 {
		return nil
	}
	db, err := c.db.open(ctx)
	if err != nil {
		return err
	}
	defer db.Close()

	skipped, err := injectStats(ctx, db, c.db.stats)
	if err != nil {
		return fmt.Errorf("re-apply statistics: %w", err)
	}
	c.skipped = append(c.skipped, skipped...)

	relations, err := relationList(ctx, db)
	if err != nil {
		return err
	}

	var blockSize int
	if err := db.QueryRowContext(ctx, query("block-size")).Scan(&blockSize); err != nil {
		return fmt.Errorf("block size: %w", err)
	}

	for _, rel := range relations {
		if before[rel.subject()] {
			continue
		}
		if rel.kind != "i" {
			c.unknown = append(c.unknown, rel.subject())
			continue
		}

		var rows float64
		if err := db.QueryRowContext(ctx, query("index-table-rows"), rel.schema, rel.name).Scan(&rows); err != nil {
			return fmt.Errorf("rows behind %s: %w", rel.subject(), err)
		}
		if rows <= 0 {
			c.unknown = append(c.unknown, rel.subject())
			continue
		}

		pages := int64(math.Ceil(rows * 40 / float64(blockSize)))
		if _, err := db.ExecContext(ctx, query("restore-relation-stats"), rel.schema, rel.name, pages, rows); err != nil {
			return fmt.Errorf("size %s: %w", rel.subject(), err)
		}
		c.sized = append(c.sized, rel.subject())
	}

	return autovacuumOff(ctx, db)
}
