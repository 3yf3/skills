#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$REPO_ROOT/skills"
DIST_DIR="$REPO_ROOT/dist"
EXPORTS_DIR="$REPO_ROOT/exports/chatgpt"

DO_PULL=0
BUILD_ONLY=0

for arg in "$@"; do
  case "$arg" in
    --pull) DO_PULL=1 ;;
    --build-only) BUILD_ONLY=1 ;;
    *)
      echo "Usage: $0 [--pull] [--build-only]" >&2
      exit 1
      ;;
  esac
done

if [[ "$DO_PULL" -eq 1 ]]; then
  echo "[1/3] Pulling latest changes from Git..."
  git -C "$REPO_ROOT" pull --ff-only
fi

mkdir -p "$DIST_DIR" "$EXPORTS_DIR"

echo "[Build] Packaging ChatGPT ZIP archives and single-file Markdown exports..."
for skill_path in "$SKILLS_DIR"/*; do
  [[ -d "$skill_path" && -f "$skill_path/SKILL.md" ]] || continue
  name="$(basename "$skill_path")"

  # 1. Build cross-platform ZIP
  zip_path="$DIST_DIR/$name.zip"
  rm -f "$zip_path"
  if command -v zip >/dev/null 2>&1; then
    (cd "$skill_path" && zip -qr "$zip_path" .)
  elif command -v python3 >/dev/null 2>&1; then
    python3 - "$skill_path" "$zip_path" <<'PY'
import os, sys, zipfile
src, dst = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(dst, "w", zipfile.ZIP_DEFLATED) as zf:
    for root, _, files in os.walk(src):
        for fn in sorted(files):
            full = os.path.join(root, fn)
            rel = os.path.relpath(full, src).replace("\\", "/")
            zf.write(full, rel)
PY
  else
    echo "Warning: neither 'zip' nor 'python3' found; skipping $zip_path" >&2
  fi

  # 2. Build consolidated single-file Markdown
  export_path="$EXPORTS_DIR/$name.md"
  {
    echo "<!-- Auto-generated from skills/$name for ChatGPT Projects / Custom GPT -->"
    cat "$skill_path/SKILL.md"
    if [[ -d "$skill_path/references" ]]; then
      for ref in "$skill_path/references"/*.md; do
        [[ -f "$ref" ]] || continue
        printf "\n\n---\n\n<!-- Reference: references/%s -->\n" "$(basename "$ref")"
        cat "$ref"
      done
    fi
    printf "\n"
  } > "$export_path"

  echo "  - Built dist/$name.zip and exports/chatgpt/$name.md"
done

if [[ "$BUILD_ONLY" -eq 1 ]]; then
  echo "Done (build only)."
  exit 0
fi

echo "[Sync] Updating local skill directories..."
for target in \
  "$HOME/.gemini/config/skills" \
  "$HOME/.codex/skills" \
  "$HOME/.agents/skills"; do
  mkdir -p "$target"
  for skill_path in "$SKILLS_DIR"/*; do
    [[ -d "$skill_path" && -f "$skill_path/SKILL.md" ]] || continue
    name="$(basename "$skill_path")"
    rm -rf "$target/$name"
    cp -R "$skill_path" "$target/$name"
  done
  echo "  - Synced to $target"
done

echo "All done! Antigravity, Codex, and ChatGPT packages are up to date."
