#!/bin/bash
# record or check the plans the lab's queries get, per major.
# usage: lab-plans.sh record <lab-uri>            writes testdata/lab/plans/pg<major>.txt
#        lab-plans.sh check <facts> <server-uri>  brings up a stunt database and diffs
# STUNTDB overrides the binary; it defaults to ~/bin/stuntdb, where make build puts it.
set -euo pipefail

here=$(cd "$(dirname "$0")/.." && pwd)
queries=$here/testdata/lab/queries.sql
plans=$here/testdata/lab/plans
stuntdb=${STUNTDB:-$HOME/bin/stuntdb}

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

usage() {
	echo "usage: $0 record <lab-uri>" >&2
	echo "       $0 check <facts> <server-uri>" >&2
	exit 1
}

major_of() {
	psql -X -A -t -v ON_ERROR_STOP=1 "$1" -c "select current_setting('server_version_num')::int / 10000"
}

# a shape is the node tree: costs, rows and widths go, every detail line goes
# (it carries a colon and names no node), and the depth becomes two spaces
shape() {
	sed -E 's/[[:space:]]*\(cost=[^)]*\)//' "$1" | awk '
		/: / || /:$/ { next }
		match($0, /^ *->  /) {
			indent = ""
			for (i = 0; i < RLENGTH / 6; i++) indent = indent "  "
			print indent substr($0, RLENGTH + 1)
			next
		}
		{ print }'
}

record() {
	local uri=$1 major rows
	major=$(major_of "$uri")
	rows=$(psql -X -A -t -v ON_ERROR_STOP=1 "$uri" -c "select coalesce((select reltuples::bigint from pg_class where oid = to_regclass('orders')), -1)")
	if [ "$rows" -lt 1000000 ]; then
		echo "orders has $rows rows: load schema.sql and seed.sql, and analyze, before recording" >&2
		exit 1
	fi
	psql -X -A -t -v ON_ERROR_STOP=1 "$uri" -f "$queries" > "$work/plans"
	shape "$work/plans" > "$plans/pg$major.txt"
	echo "wrote $plans/pg$major.txt, $(grep -c '^== ' "$work/plans") plans"
}

check() {
	local facts=$1 uri=$2 major
	major=$(major_of "$uri")
	LABPLANS_QUERIES=$queries LABPLANS_OUT=$work/plans \
		"$stuntdb" up "$facts" --server "$uri" -- \
		sh -c 'psql "$DATABASE_URL" -X -A -t -v ON_ERROR_STOP=1 -f "$LABPLANS_QUERIES" > "$LABPLANS_OUT"' \
		> "$work/up" 2>&1 || {
		cat "$work/up" >&2
		exit 1
	}
	grep '^skipped  ' "$work/up" >&2 || true

	shape "$work/plans" > "$work/shapes"
	diff -u "$plans/pg$major.txt" "$work/shapes"
	echo "ok pg$major: $(grep -c '^== ' "$work/plans") plans match the lab"
}

[ $# -ge 2 ] || usage
case $1 in
record) [ $# -eq 2 ] || usage; record "$2" ;;
check) [ $# -eq 3 ] || usage; check "$2" "$3" ;;
*) usage ;;
esac
