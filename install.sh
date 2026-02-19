#!/bin/bash
# Engineering Failures Bible — Install Script
# Compatible with: Claude Code, Google Antigravity, Cursor, Codex CLI
#
# Usage:
#   ./install.sh              # Install all skills for all platforms
#   ./install.sh claude       # Install for Claude Code only
#   ./install.sh antigravity  # Install for Google Antigravity only
#   ./install.sh rust go java # Install specific languages only

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Directories
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_SRC="$SCRIPT_DIR/skills"

CLAUDE_DIR="$HOME/.claude/skills"
ANTIGRAVITY_DIR="$HOME/.gemini/antigravity/skills"

# All available skills
ALL_SKILLS=(
  "engineering-failures-rust"
  "engineering-failures-go"
  "engineering-failures-php"
  "engineering-failures-nodejs"
  "engineering-failures-dotnet"
  "engineering-failures-java-springboot"
)

# Parse arguments
PLATFORMS=()
SELECTED_SKILLS=()

for arg in "$@"; do
  case "$arg" in
    claude)       PLATFORMS+=("claude") ;;
    antigravity)  PLATFORMS+=("antigravity") ;;
    rust)         SELECTED_SKILLS+=("engineering-failures-rust") ;;
    go)           SELECTED_SKILLS+=("engineering-failures-go") ;;
    php)          SELECTED_SKILLS+=("engineering-failures-php") ;;
    nodejs|node)  SELECTED_SKILLS+=("engineering-failures-nodejs") ;;
    dotnet|csharp) SELECTED_SKILLS+=("engineering-failures-dotnet") ;;
    java|springboot) SELECTED_SKILLS+=("engineering-failures-java-springboot") ;;
    all)          ;; # default
    *)            echo -e "${RED}Unknown argument: $arg${NC}"; exit 1 ;;
  esac
done

# Defaults
if [ ${#PLATFORMS[@]} -eq 0 ]; then
  PLATFORMS=("claude" "antigravity")
fi
if [ ${#SELECTED_SKILLS[@]} -eq 0 ]; then
  SELECTED_SKILLS=("${ALL_SKILLS[@]}")
fi

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE} Engineering Failures Bible — Installer${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""
echo -e "Platforms: ${GREEN}${PLATFORMS[*]}${NC}"
echo -e "Skills:    ${GREEN}${#SELECTED_SKILLS[@]} language(s)${NC}"
echo ""

install_count=0

for platform in "${PLATFORMS[@]}"; do
  case "$platform" in
    claude)
      TARGET_DIR="$CLAUDE_DIR"
      echo -e "${YELLOW}[Claude Code]${NC} Installing to $TARGET_DIR"
      ;;
    antigravity)
      TARGET_DIR="$ANTIGRAVITY_DIR"
      echo -e "${YELLOW}[Antigravity]${NC} Installing to $TARGET_DIR"
      ;;
  esac

  mkdir -p "$TARGET_DIR"

  for skill in "${SELECTED_SKILLS[@]}"; do
    SRC="$SKILLS_SRC/$skill"
    DEST="$TARGET_DIR/$skill"

    if [ ! -d "$SRC" ]; then
      echo -e "  ${RED}[SKIP]${NC} $skill — source not found"
      continue
    fi

    # Remove old installation if exists
    if [ -L "$DEST" ]; then
      rm "$DEST"
    elif [ -d "$DEST" ]; then
      rm -rf "$DEST"
    fi

    # Create symlink (preferred) or copy
    if ln -s "$SRC" "$DEST" 2>/dev/null; then
      echo -e "  ${GREEN}[LINK]${NC} $skill"
    else
      cp -r "$SRC" "$DEST"
      echo -e "  ${GREEN}[COPY]${NC} $skill"
    fi

    install_count=$((install_count + 1))
  done
  echo ""
done

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} Done! Installed $install_count skill(s).${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Quick start:"
echo "  Claude Code:  /ef-rust, /ef-go, /ef-php, /ef-node, /ef-dotnet, /ef-java"
echo "  Antigravity:  Same commands work automatically"
echo ""
echo "For help: see README.md"
