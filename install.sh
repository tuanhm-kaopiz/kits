#!/usr/bin/env bash
# Vibe DevKit installer — layered: core → preset → project (.vibe/)
set -euo pipefail

DEVKIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GLOBAL=false
PROJECT_ONLY=false
UPDATE_CORE=false
PRESET=""
TARGET=""

usage() {
  cat <<'EOF'
Vibe DevKit Installer (layered)

Usage:
  ./install.sh [OPTIONS] [TARGET_DIR]

Options:
  --global         Install commands + core skills to ~/.cursor
  --preset NAME    Apply stack preset (see: vibe list-presets)
  --project-only   Sync .vibe/ extensions only (no core overwrite)
  --update-core    Force refresh core rules/commands (00-09, vibe-*)
  --help           Show help

Layers (lowest priority first):
  1. Core      — devkit .cursor/ (00-09 rules, vibe-* skills/commands)
  2. Preset    — presets/<name>/ (10-19 rules, stack skills)
  3. Project   — .vibe/ (90-99 rules, custom skills) — NEVER overwritten

Examples:
  ./install.sh --preset vue-element-plus-admin ~/warehouse-admin
  ./install.sh --preset fastapi ~/api-service
  ./install.sh --project-only ~/projects/my-app    # after editing .vibe/
  ./install.sh --global --preset flutter-supabase
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --global) GLOBAL=true; shift ;;
    --project-only) PROJECT_ONLY=true; shift ;;
    --update-core) UPDATE_CORE=true; shift ;;
    --preset) PRESET="${2:-}"; shift 2 ;;
    --help|-h) usage; exit 0 ;;
    -*) echo "Unknown option: $1"; usage; exit 1 ;;
    *) TARGET="$1"; shift ;;
  esac
done

TARGET="${TARGET:-.}"
TARGET="$(cd "$TARGET" && pwd)"

copy_dir() {
  local src="$1" dest="$2"
  [[ -d "$src" ]] || return 0
  mkdir -p "$dest"
  if command -v rsync &>/dev/null; then
    rsync -a "$src/" "$dest/"
  else
    cp -R "$src/." "$dest/"
  fi
}

copy_file() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
}

install_core() {
  echo "  [core] rules, commands, skills"
  if $UPDATE_CORE || [[ ! -d "$TARGET/.cursor/rules" ]]; then
    copy_dir "$DEVKIT_ROOT/.cursor/rules" "$TARGET/.cursor/rules"
    copy_dir "$DEVKIT_ROOT/.cursor/commands" "$TARGET/.cursor/commands"
    copy_dir "$DEVKIT_ROOT/.cursor/skills" "$TARGET/.cursor/skills"
  else
    # Merge: only add missing vibe-* items
    for f in "$DEVKIT_ROOT/.cursor/commands"/vibe-*.md; do
      [[ -f "$f" ]] && cp -n "$f" "$TARGET/.cursor/commands/" 2>/dev/null || cp "$f" "$TARGET/.cursor/commands/"
    done
    copy_dir "$DEVKIT_ROOT/.cursor/skills" "$TARGET/.cursor/skills"
    for f in "$DEVKIT_ROOT/.cursor/rules"/0*.mdc; do
      [[ -f "$f" ]] && cp "$f" "$TARGET/.cursor/rules/"
    done
    echo "  [core] merged (existing 90-* rules preserved)"
  fi
}

install_preset() {
  local preset_dir="$DEVKIT_ROOT/presets/$PRESET"
  if [[ ! -d "$preset_dir" ]]; then
    echo "ERROR: preset '$PRESET' not found in presets/"
    echo "Available: $(ls "$DEVKIT_ROOT/presets" 2>/dev/null | tr '\n' ' ')"
    exit 1
  fi
  echo "  [preset:$PRESET] rules + skills"
  copy_dir "$preset_dir/rules" "$TARGET/.cursor/rules"
  copy_dir "$preset_dir/skills" "$TARGET/.cursor/skills"
  if [[ -f "$preset_dir/vibe.config.yaml" ]]; then
    if [[ -f "$TARGET/vibe.config.yaml" ]] && ! $UPDATE_CORE; then
      echo "  [preset] vibe.config.yaml exists — merge manually or use --update-core"
    else
      copy_file "$preset_dir/vibe.config.yaml" "$TARGET/vibe.config.yaml"
    fi
  fi
}

install_project_extensions() {
  local vibe_dir="$TARGET/.vibe"
  if [[ ! -d "$vibe_dir" ]]; then
    copy_dir "$DEVKIT_ROOT/.vibe" "$vibe_dir"
    echo "  [.vibe] scaffold created"
  fi
  echo "  [.vibe] syncing project rules + skills"
  if [[ -d "$vibe_dir/rules" ]]; then
    for f in "$vibe_dir/rules"/*.mdc; do
      [[ -f "$f" ]] || continue
      [[ "$(basename "$f")" == *.example.* ]] && continue
      cp "$f" "$TARGET/.cursor/rules/"
    done
  fi
  if [[ -d "$vibe_dir/skills" ]]; then
    for d in "$vibe_dir/skills"/*/; do
      [[ -d "$d" ]] || continue
      [[ -f "${d}SKILL.example.md" ]] && continue
      [[ -f "${d}SKILL.md" ]] || continue
      copy_dir "$d" "$TARGET/.cursor/skills/$(basename "$d")"
    done
  fi
  if [[ -f "$vibe_dir/constitution.patch.md" ]]; then
    local marker="<!-- vibe-devkit constitution patch -->"
    local dest="$TARGET/constitution/CONSTITUTION.md"
    mkdir -p "$(dirname "$dest")"
    [[ -f "$dest" ]] || copy_file "$DEVKIT_ROOT/constitution/CONSTITUTION.md" "$dest"
    if ! grep -qF "$marker" "$dest" 2>/dev/null; then
      {
        echo ""
        echo "$marker"
        cat "$vibe_dir/constitution.patch.md"
      } >> "$dest"
      echo "  [.vibe] constitution.patch.md appended"
    fi
  fi
}

install_hooks() {
  if [[ ! -d "$DEVKIT_ROOT/.cursor/hooks" ]]; then
    return 0
  fi
  echo "  [hooks] gate-prompt beforeSubmitPrompt"
  copy_dir "$DEVKIT_ROOT/.cursor/hooks" "$TARGET/.cursor/hooks"
  chmod +x "$TARGET/.cursor/hooks/"*.sh 2>/dev/null || true
  if [[ -f "$DEVKIT_ROOT/.cursor/hooks.json" ]]; then
    if [[ -f "$TARGET/.cursor/hooks.json" ]] && ! $UPDATE_CORE; then
      echo "  [hooks] hooks.json exists — merge vibe hook manually or use --update-core"
    else
      copy_file "$DEVKIT_ROOT/.cursor/hooks.json" "$TARGET/.cursor/hooks.json"
    fi
  fi
}

install_scripts() {
  echo "  [scripts] vibe.py CLI"
  copy_dir "$DEVKIT_ROOT/scripts" "$TARGET/scripts"
  chmod +x "$TARGET/scripts/"*.py 2>/dev/null || true
  if [[ -f "$DEVKIT_ROOT/bin/vibe" ]]; then
    mkdir -p "$TARGET/bin"
    copy_file "$DEVKIT_ROOT/bin/vibe" "$TARGET/bin/vibe"
    chmod +x "$TARGET/bin/vibe"
  fi
}

install_project() {
  echo "==> Installing Vibe DevKit into: $TARGET"

  if $PROJECT_ONLY; then
    install_project_extensions
    echo "✅ Project extensions synced."
    return
  fi

  # Universal files
  for f in AGENTS.md; do
    if [[ -f "$TARGET/$f" ]] && ! $UPDATE_CORE; then
      echo "  skip (exists): $f"
    else
      copy_file "$DEVKIT_ROOT/$f" "$TARGET/$f"
    fi
  done
  ln -sf AGENTS.md "$TARGET/CLAUDE.md" 2>/dev/null || cp "$TARGET/AGENTS.md" "$TARGET/CLAUDE.md"

  for d in constitution workflow templates; do
    copy_dir "$DEVKIT_ROOT/$d" "$TARGET/$d"
  done

  if [[ ! -f "$TARGET/vibe.config.yaml" ]]; then
    copy_file "$DEVKIT_ROOT/vibe.config.yaml" "$TARGET/vibe.config.yaml"
  fi

  mkdir -p "$TARGET/.cursor" "$TARGET/docs/vibe"
  touch "$TARGET/docs/vibe/.gitkeep"

  # Onboarding docs + gold-standard example feature
  mkdir -p "$TARGET/docs"
  for doc in ONBOARDING.md MIGRATION.md GUIDE.md PRESETS.md; do
    [[ -f "$DEVKIT_ROOT/docs/$doc" ]] && copy_file "$DEVKIT_ROOT/docs/$doc" "$TARGET/docs/$doc"
  done
  if [[ -d "$DEVKIT_ROOT/docs/vibe/000-example-user-login" ]] && \
     [[ ! -d "$TARGET/docs/vibe/000-example-user-login" ]]; then
    copy_dir "$DEVKIT_ROOT/docs/vibe/000-example-user-login" "$TARGET/docs/vibe/000-example-user-login"
    echo "  [docs] example feature 000-example-user-login"
  fi

  install_core
  [[ -n "$PRESET" ]] && install_preset
  install_project_extensions
  install_hooks
  install_scripts

  copy_dir "$DEVKIT_ROOT/.claude/commands" "$TARGET/.claude/commands" 2>/dev/null || true

  echo ""
  echo "✅ Install complete."
  echo "   Preset: ${PRESET:-none}"
  echo "   Custom:  edit .vibe/ then run --project-only"
  echo "   Validate: ./bin/vibe validate --strict"
}

install_global() {
  local CURSOR_HOME="${CURSOR_HOME:-$HOME/.cursor}"
  echo "==> Global install: $CURSOR_HOME"
  mkdir -p "$CURSOR_HOME/commands" "$CURSOR_HOME/skills"
  copy_dir "$DEVKIT_ROOT/.cursor/commands" "$CURSOR_HOME/commands"
  copy_dir "$DEVKIT_ROOT/.cursor/skills" "$CURSOR_HOME/skills"
  if [[ -n "$PRESET" ]] && [[ -d "$DEVKIT_ROOT/presets/$PRESET/skills" ]]; then
    copy_dir "$DEVKIT_ROOT/presets/$PRESET/skills" "$CURSOR_HOME/skills"
  fi
  echo "✅ Global commands/skills installed."
}

$GLOBAL && install_global
install_project

echo ""
echo "Docs: workflow/PIPELINE.md | .vibe/README.md"
