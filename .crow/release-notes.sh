#!/bin/sh
# Prints the commits since the previous release tag as Markdown.
# Off a tag there is no release to describe, so it prints nothing.
set -eu

tag="${CI_COMMIT_TAG:-}"
[ -n "$tag" ] || exit 0

git config --global --add safe.directory "$PWD"
range="$tag"
if previous="$(git describe --tags --abbrev=0 --match 'v*' "$tag^" 2>/dev/null)"; then
  range="$previous..$tag"
fi

echo "## What's Changed"
echo
git log --no-merges --format='* %s (%h)' "$range"
