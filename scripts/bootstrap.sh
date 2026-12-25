#!/usr/bin/env bash
# Copy the fleet files into a local clone of a product repo.
#   scripts/bootstrap.sh ../acme-web your-github-login
# Existing files are never overwritten. Review, commit and push yourself.
set -euo pipefail
target="${1:?usage: bootstrap.sh <path-to-product-repo-clone> <github-login>}"
login="${2:?usage: bootstrap.sh <path-to-product-repo-clone> <github-login>}"
src="$(cd "$(dirname "$0")/../product-repo" && pwd)"
[ -d "$target/.git" ] || { echo "$target is not a git clone" >&2; exit 1; }

copy() {
  local rel="$1"
  if [ -e "$target/$rel" ]; then echo "skip   $rel (exists)"; return; fi
  mkdir -p "$(dirname "$target/$rel")"
  sed "s/your-github-login/$login/g" "$src/$rel" > "$target/$rel"
  echo "added  $rel"
}
copy CLAUDE.md
copy .fleet/repo.yaml
copy .github/CODEOWNERS
echo
echo "Next: fill in CLAUDE.md and .fleet/repo.yaml, commit, push, then turn on branch protection (see product-repo/README.md)."
