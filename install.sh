#!/bin/bash

# Nebula Skill Installer
# Installs the nebula skill for Claude Code

set -e

SKILL_NAME="nebula"
SKILL_FILE="nebula.md"
SKILLS_DIR="$HOME/.claude/skills"

echo "🌌 Nebula Skill Installer"
echo ""

# Create skills directory if it doesn't exist
if [ ! -d "$SKILLS_DIR" ]; then
    echo "Creating skills directory: $SKILLS_DIR"
    mkdir -p "$SKILLS_DIR"
fi

# Check if skill already exists
if [ -f "$SKILLS_DIR/$SKILL_FILE" ]; then
    echo "⚠️  Nebula skill already exists at $SKILLS_DIR/$SKILL_FILE"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 1
    fi
    rm "$SKILLS_DIR/$SKILL_FILE"
fi

# Install the skill
if [ -f "$SKILL_FILE" ]; then
    cp "$SKILL_FILE" "$SKILLS_DIR/"
    echo "✅ Nebula skill installed to $SKILLS_DIR/$SKILL_FILE"
else
    echo "❌ Error: $SKILL_FILE not found in current directory"
    echo "Please run this script from the nebula skill directory"
    exit 1
fi

echo ""
echo "🎉 Installation complete!"
echo ""
echo "Usage:"
echo "  /nebula                    - Invoke reflection manually"
echo "  \"what did we learn?\"       - Natural language invocation"
echo ""
echo "Optional: Set up auto-reminder hook"
echo "  /update-config             - Use Claude to configure hook"
echo ""
echo "Documentation:"
echo "  README.md                  - Full documentation"
echo "  EXAMPLES.md                - Usage examples"
echo ""
echo "Happy learning! 🌠"
