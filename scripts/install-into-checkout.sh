#!/usr/bin/env bash
set -euo pipefail
SOURCE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET="${1:-$HOME/Downloads/nexyra-public-homepage}"
if [[ ! -d "$TARGET/.git" && ! -f "$TARGET/.git" ]]; then
  if [[ -e "$TARGET" && -n "$(ls -A "$TARGET" 2>/dev/null || true)" ]]; then
    echo "Refusing to overwrite nonempty destination: $TARGET" >&2
    exit 1
  fi
  git clone git@github-nexyra:nexyra-builds/nexyra-builds.git "$TARGET"
fi
REMOTE="$(git -C "$TARGET" remote get-url origin)"
case "$REMOTE" in
  git@github-nexyra:nexyra-builds/nexyra-builds.git|git@github.com:nexyra-builds/nexyra-builds.git|https://github.com/nexyra-builds/nexyra-builds.git|git@github-nexyra:nexyra-builds/nexyra-builds|git@github.com:nexyra-builds/nexyra-builds|https://github.com/nexyra-builds/nexyra-builds)
    ;;
  *)
    echo "Refusing to install into unexpected remote: $REMOTE" >&2
    exit 1
    ;;
esac
if [[ -f "$TARGET/README.md" ]]; then
  cp -p -- "$TARGET/README.md" "$TARGET/README.md.backup.$(date +%Y%m%d-%H%M%S)"
fi
mkdir -p "$TARGET/assets"
cp -f -- "$SOURCE/README.md" "$TARGET/README.md"
cp -a -- "$SOURCE/assets/." "$TARGET/assets/"
if [[ -e "$TARGET/profile" ]]; then
  echo "A legacy profile directory exists in the destination; review it manually." >&2
fi
git -C "$TARGET" add -- README.md assets
printf '
Staged Nexyra homepage in %s
' "$TARGET"
printf 'Review: git -C "%s" diff --cached --stat
' "$TARGET"
printf 'Commit and push after reviewing.
'
