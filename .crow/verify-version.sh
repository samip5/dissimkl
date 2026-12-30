#!/bin/sh
# Fails a tag build whose binary reports a version other than the tag.
# Usage: verify-version.sh "<output of dissimkl --version>"
set -eu

echo "$1"
tag="${CI_COMMIT_TAG:-}"
if [ -n "$tag" ] && [ "$1" != "dissimkl ${tag#v}" ]; then
  echo "expected 'dissimkl ${tag#v}', got '$1'" >&2
  exit 1
fi
