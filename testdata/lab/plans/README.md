# Plans per major

`../queries.sql` is the lab's application query set with the values its fixtures
use. `pg<major>.txt` is what the lab's own database gives each of them, reduced
to a shape:

- costs, rows and widths are removed: they drift with the statistics sample and
  never decide whether two plans are the same plan;
- detail lines are removed too — every `Index Cond`, `Filter` and `Sort Key`
  carries a colon and names no node — leaving the tree of node types, relations
  and indexes, which is what a change is judged on.

## Recording and checking

Run from the repository root:

```sh
# from a lab database that has schema.sql and seed.sql loaded
scripts/lab-plans.sh record postgres://postgres:lab@localhost:5432/lab

# through a stunt database built from the committed facts
scripts/lab-plans.sh check testdata/lab/facts postgres://postgres:lab@localhost:5432/postgres
```

`record` connects with `psql` and needs the lab's data; `check` runs
`stuntdb up` and needs `pg_regresql` on the server, nothing more. Both take the
major from the server, so one lab per major is enough to produce or verify that
major's file. `STUNTDB` overrides the binary if it is not in `~/bin`.

## The differences

The facts are captured on 18.7 and the lab is seeded identically on every major,
so `pg18.txt` is the reference and the other files show what the server changes.

| major | what changes |
|---:|---|
| 16 | `s09_tenant_customer_items` splits the aggregate around the gather |
| 17 | as 16 |
| 18 | reference |
| 19 | nothing: all ten plans have the shape 18 gives them |

`s09` is the only difference: 16 and 17 split the aggregate into a `Partial
GroupAggregate` below the gather and a `Finalize GroupAggregate` above it, where
18 groups once above the gather.

```
pg18.txt                              pg16.txt and pg17.txt
Limit                                 Limit
  Sort                                  Sort
    GroupAggregate                      Finalize GroupAggregate
      Gather Merge                        Gather Merge
        Sort                                Partial GroupAggregate
          Nested Loop                         Sort
            ...                                 Nested Loop
                                                  ...
```

Below the gather the two trees hold the same nodes at one level more
indentation: the parallel hash join, the bitmap scan on `orders` through
`orders_tenant_created_idx`, the parallel hash on `customers`, and the index
scan on `order_items`. No setting the older majors lack is involved: turning
`enable_group_by_reordering` off on 18 leaves its plan unchanged.

## The fixture

`../seed.sql` sorts the orders insert by id. Without that, the physical order of
`orders` followed whichever join the insert plan chose, and on 19 it came out
sorted by `customer_id`: `pg_stats.correlation` for that column was 1 where the
facts said 0, and `s06_customer_orders` planned as an index scan against the
bitmap the same facts give. A sorted insert also packs the index — 2,596 pages
against 3,412 when rows arrive in random order. Sorting by id makes the layout
the same on every major, and `../facts` was captured again from it.

The three settings the older majors lack (`enable_distinct_reordering`,
`enable_group_by_reordering` and `enable_self_join_elimination`) are skipped
when the facts load there, and are reported on stderr by `check`; they move
none of these plans.
