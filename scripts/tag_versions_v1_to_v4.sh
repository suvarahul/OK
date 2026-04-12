#!/usr/bin/env bash
set -euo pipefail

# Creates annotated tags v1..v4 on the current HEAD.
# If a remote named origin exists, push tags with:
#   git push origin v1 v2 v3 v4

for v in 1 2 3 4; do
  tag="v${v}"
  if git rev-parse "$tag" >/dev/null 2>&1; then
    echo "Tag $tag already exists; skipping"
  else
    git tag -a "$tag" -m "Release $tag"
    echo "Created $tag"
  fi
done

echo "Done."
if git remote get-url origin >/dev/null 2>&1; then
  echo "To push tags: git push origin v1 v2 v3 v4"
else
  echo "No origin remote configured; set a remote first, then push tags."
fi
