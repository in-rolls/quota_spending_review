#!/bin/sh
set -eu
# Pin the teaching extract to its Git blob so later revisions cannot change the benchmark.
blob=a2d6684bfac6c011821b4e3f6c67e0b8e6dd208e
mkdir -p data/replication
path=data/replication/qss.csv
if test -e "$path"; then
  test "$(git hash-object "$path")" = "$blob"
  exit
fi
gh api "repos/kosukeimai/qss/git/blobs/$blob" -H 'Accept: application/vnd.github.raw+json' > "$path.part"
test "$(git hash-object "$path.part")" = "$blob"
mv "$path.part" "$path"
