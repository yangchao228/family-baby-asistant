#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DIST_DIR="$ROOT_DIR/dist"
PUBLISH_ROOT="$DIST_DIR/publish"
INCLUDE_PATHS=(
  "SKILL.md"
  "feishu_config.example.md"
  "scripts"
  "rules"
  "templates"
  "examples"
)

slug="$(awk -F': ' '/^name:/ {print $2; exit}' "$ROOT_DIR/SKILL.md")"
version="$(jq -r '.version // empty' "$ROOT_DIR/skill.json")"

if [[ -z "${slug:-}" || -z "${version:-}" ]]; then
  echo "failed to parse name from SKILL.md or version from skill.json" >&2
  exit 1
fi

publish_dir="$PUBLISH_ROOT/$slug"
archive_path="$DIST_DIR/${slug}-v${version}.skill"

rm -rf "$publish_dir"
mkdir -p "$publish_dir"

for path in "${INCLUDE_PATHS[@]}"; do
  if [[ -e "$ROOT_DIR/$path" ]]; then
    cp -R "$ROOT_DIR/$path" "$publish_dir/"
  else
    echo "missing required publish path: $path" >&2
    exit 1
  fi
done

rm -f "$publish_dir/scripts/package_skill.sh"

rm -f "$archive_path"
(
  cd "$PUBLISH_ROOT"
  zip -qr "$archive_path" "$slug"
)

echo "publish_dir=$publish_dir"
echo "archive_path=$archive_path"
