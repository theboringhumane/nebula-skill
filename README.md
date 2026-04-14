# 🌌 Nebula

**Intelligent reflection and learning system for Claude Code**

Nebula automatically captures insights, learnings, and context from your Claude Code sessions and builds a persistent memory system that makes future conversations more contextual and efficient.

## Features

- 🧠 **Structured reflection** - Five targeted questions extract meaningful learnings
- 💾 **Persistent memory** - Insights saved to Claude Code's memory system
- 🎯 **Smart filtering** - Only saves actionable, non-obvious learnings
- 🔄 **Deduplication** - Updates existing memories instead of creating duplicates
- 📅 **Date normalization** - Auto-converts relative dates to absolute
- 🌐 **Global scope** - Works across all projects

## Quick Start

### Installation

**Automated (Recommended)**

```bash
# Clone the repository
git clone https://github.com/theboringhumane/nebula-skill.git
cd nebula-skill

# Run installer (requires jq)
./install.sh
```

The installer:
- Copies `nebula.md` to `~/.claude/skills/`
- Registers nebula as a plugin in `~/.claude/settings.json`
- Makes `/nebula` available immediately (no restart needed)

**Manual Installation**

If you prefer manual setup or don't have `jq`:

```bash
# Copy skill file
cp nebula.md ~/.claude/skills/

# Restart Claude Code to load the skill
# OR add to settings.json:
{
  "extraKnownMarketplaces": {
    "nebula-local": {
      "source": {
        "source": "directory",
        "path": "/path/to/nebula-skill"
      }
    }
  },
  "enabledPlugins": {
    "nebula@nebula-local": true
  }
}
```

### Usage

```bash
# Manual invocation
/nebula

# Or ask naturally
"What did we learn from this?"
"Reflect on what we just did"
```

### Optional: Auto-reminder hook

Add to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "on_assistant_stop": {
      "command": "echo 'Consider: /nebula to capture learnings'",
      "description": "Remind to reflect after work"
    }
  }
}
```

Or use Claude's `/update-config` skill to add it automatically.

## What Gets Captured

### User Insights
Your role, expertise, preferences, communication style

### Feedback Learnings
What approaches to keep or avoid, with reasoning

### Project Context
Goals, timelines, constraints, decisions, active work

### External References
Where information lives (dashboards, docs, tickets, channels)

### Technical Insights
Non-obvious patterns, architectural decisions, gotchas

## Example Session

```
User: "Fix the auth timeout issue"
Claude: [fixes issue by increasing token TTL and adding refresh logic]

User: "/nebula"
Claude: [reflects]

Learnings captured:
✓ feedback_auth_timeouts.md - Use refresh tokens instead of increasing TTL
  Why: User prefers security over convenience for auth flows
✓ project_auth_rewrite.md - Auth middleware rewrite in progress, deadline 2026-04-30
✓ reference_auth_monitoring.md - Auth failures tracked in Grafana dashboard auth-metrics
```

## Memory Types

| Type | Purpose | Example |
|------|---------|---------|
| `user` | User profile & preferences | "Senior Go engineer, prefers explicit error handling" |
| `feedback` | Approach guidance | "Don't mock DB in tests - real DB required" |
| `project` | Current work context | "Payment system migration due April 30" |
| `reference` | External info sources | "Incidents tracked in Linear project OPS" |

## What Won't Be Saved

- Code patterns (derivable from reading code)
- Git history (use `git log`)
- Ephemeral tasks (use Claude's task system)
- Debug solutions (the fix is in the code)
- Content already in CLAUDE.md

## Requirements

- Claude Code CLI, Desktop, Web, or IDE extension
- Memory system enabled (default in Claude Code)
- `jq` (for automated installation) - Install with:
  - macOS: `brew install jq`
  - Linux: `apt-get install jq` or `yum install jq`
  - Windows: Download from [stedolan.github.io/jq](https://stedolan.github.io/jq/)

## How It Works

1. **Reflect** - Reviews completed work
2. **Extract** - Answers five targeted questions
3. **Filter** - Only keeps non-obvious, actionable insights
4. **Save** - Writes to memory files with proper frontmatter
5. **Index** - Updates MEMORY.md for quick loading
6. **Dedupe** - Merges with existing memories

## Philosophy

> "A nebula is where new stars form. Nebula is where new learnings emerge."

Most context is lost between Claude sessions. Code can be read, git history can be checked, but the *why* behind decisions, the *preferences* that guide work, and the *context* that shapes priorities - these fade away.

Nebula captures the signal that would otherwise be lost, building a memory system that makes each session more informed than the last.

## Contributing

Issues and PRs welcome at the repository.

## License

MIT

## Author

[@theboringhumane](https://github.com/theboringhumane)

---

⭐ Star this repo if Nebula helps you build better AI-assisted workflows
