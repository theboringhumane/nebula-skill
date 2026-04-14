#!/bin/bash

# Nebula Skill Installer
# Installs the nebula skill for Claude Code as a plugin

set -e

SKILL_NAME="nebula"
SKILL_FILE="nebula.md"
SKILLS_DIR="$HOME/.claude/skills"
SETTINGS_FILE="$HOME/.claude/settings.json"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MARKETPLACE_NAME="nebula-local"

echo "🌌 Nebula Skill Installer"
echo ""

# Ensure jq is installed for JSON manipulation
if ! command -v jq &> /dev/null; then
    echo "❌ Error: jq is required but not installed."
    echo "Install with: brew install jq (macOS) or apt-get install jq (Linux)"
    exit 1
fi

# Create skills directory if it doesn't exist
if [ ! -d "$SKILLS_DIR" ]; then
    echo "Creating skills directory: $SKILLS_DIR"
    mkdir -p "$SKILLS_DIR"
fi

# Check if skill already exists in skills dir
if [ -f "$SKILLS_DIR/$SKILL_FILE" ]; then
    echo "⚠️  Nebula skill already exists at $SKILLS_DIR/$SKILL_FILE"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Skipping skill file copy."
    else
        rm "$SKILLS_DIR/$SKILL_FILE"
        cp "$SKILL_FILE" "$SKILLS_DIR/"
        echo "✅ Updated skill file at $SKILLS_DIR/$SKILL_FILE"
    fi
else
    cp "$SKILL_FILE" "$SKILLS_DIR/"
    echo "✅ Copied skill file to $SKILLS_DIR/$SKILL_FILE"
fi

# Create settings.json if it doesn't exist
if [ ! -f "$SETTINGS_FILE" ]; then
    echo "Creating settings file: $SETTINGS_FILE"
    echo '{}' > "$SETTINGS_FILE"
fi

# Register plugin in settings.json
echo "Registering nebula plugin in settings..."

# Read current settings
CURRENT_SETTINGS=$(cat "$SETTINGS_FILE")

# Add marketplace and enable plugin using jq
UPDATED_SETTINGS=$(echo "$CURRENT_SETTINGS" | jq \
  --arg marketplace "$MARKETPLACE_NAME" \
  --arg script_dir "$SCRIPT_DIR" \
  --arg plugin "$SKILL_NAME@$MARKETPLACE_NAME" \
  '
  # Add to extraKnownMarketplaces
  .extraKnownMarketplaces //= {} |
  .extraKnownMarketplaces[$marketplace] = {
    "source": {
      "source": "directory",
      "path": $script_dir
    }
  } |
  # Add to enabledPlugins
  .enabledPlugins //= {} |
  .enabledPlugins[$plugin] = true
  ')

# Write updated settings
echo "$UPDATED_SETTINGS" > "$SETTINGS_FILE"

echo "✅ Plugin registered in $SETTINGS_FILE"
echo ""
echo "🎉 Installation complete!"
echo ""
echo "Usage:"
echo "  /nebula                    - Invoke reflection manually"
echo "  \"what did we learn?\"       - Natural language invocation"
echo ""
echo "The skill is now available immediately (no restart required)."
echo ""
echo "Optional: Set up auto-reminder hook"
echo "  Run: /update-config"
echo "  Then ask: 'Add hook to remind me to run /nebula after work'"
echo ""
echo "Documentation:"
echo "  README.md                  - Full documentation"
echo "  EXAMPLES.md                - Usage examples"
echo ""
echo "Happy learning! 🌠"
