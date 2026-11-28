-- name: restore-relation-stats
select pg_catalog.pg_restore_relation_stats(
	'schemaname', $1::text,
	'relname', $2::text,
	'relpages', $3::integer,
	'reltuples', $4::real,
	'relallvisible', 0::integer
)
