#!/usr/bin/env bash
# Export a schema-only dump of one MHCT database, normalized so re-runs diff cleanly.
#
# Usage: MYSQL_PWD=... scripts/export-schema.sh <host> <port> <user> <schema> <out-file>
#
# The password is read from MYSQL_PWD and never passed as an argument.
# Uses a local `mysqldump` if one is on PATH, otherwise runs it from the mysql:8.4 image
# (from inside Docker, use host.docker.internal to reach a server on the host).
#
# Canonical baseline files live in database/schema/ (see docs/schema-notes.md).
set -euo pipefail

if [ "$#" -ne 5 ]; then
    echo "Usage: MYSQL_PWD=... $0 <host> <port> <user> <schema> <out-file>" >&2
    exit 2
fi
host=$1 port=$2 user=$3 schema=$4 out=$5

if [ -z "${MYSQL_PWD:-}" ]; then
    read -r -s -p "Password for $user@$host: " MYSQL_PWD
    echo >&2
    export MYSQL_PWD
fi

args=(--host="$host" --port="$port" --user="$user"
      --no-data --routines --triggers --events
      --skip-comments --skip-dump-date --set-gtid-purged=OFF --no-tablespaces
      --databases "$schema")

if command -v mysqldump >/dev/null 2>&1; then
    dump() { mysqldump "${args[@]}"; }
else
    dump() { docker run --rm -i -e MYSQL_PWD mysql:8.4 mysqldump "${args[@]}"; }
fi

# Replace $out only after the whole export succeeds, so a failure keeps the existing baseline.
tmp=$(mktemp "$out.XXXXXX")
trap 'rm -f "$tmp"' EXIT

dump \
    | sed -E \
        -e 's/ AUTO_INCREMENT=[0-9]+//' \
        -e 's#/\*!50013 DEFINER=[^*]* SQL SECURITY DEFINER \*/##' \
        -e 's/DEFINER=`[^`]*`@`[^`]*` ?//g' \
    > "$tmp"
chmod 644 "$tmp"
mv "$tmp" "$out"

echo "Wrote $out ($(grep -c 'CREATE TABLE' "$out") tables)" >&2
