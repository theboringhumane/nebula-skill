---
name: nebula
description: Intelligent reflection system that captures learnings and builds memory over time
version: 1.0.1
author: theboringhumane
trigger: Manual invocation (/nebula) or after significant work completion
global: true
---

# 🌌 Nebula

> Where new stars form, where new learnings emerge

Nebula is an intelligent reflection protocol for Claude Code that automatically captures insights, learnings, and context from your work sessions and builds a persistent memory system.

## What it does

After completing work, Nebula guides Claude through a structured reflection process to extract and save:
- **User insights** - Your role, preferences, expertise level
- **Feedback learnings** - What approaches to keep or avoid
- **Project context** - Goals, timelines, constraints, decisions
- **External references** - Where information lives (dashboards, docs, tickets)

All learnings are saved to Claude Code's memory system, making future sessions more contextual and efficient.

## When to use

- ✅ After completing non-trivial implementation tasks
- ✅ After debugging sessions that revealed insights
- ✅ After receiving user corrections or feedback
- ✅ When discovering non-obvious patterns or conventions
- ✅ Manually: `/nebula` or "what did we learn from this?"

## Reflection process

Nebula asks five targeted questions:

### 1. User insights
**What did I learn about the user?**
- Role, expertise level, domain knowledge
- Preferences for how work should be done
- Communication style and priorities

→ Saves to `user_*.md` memory files

### 2. Feedback learnings
**What did I learn about how to approach work?**
- User corrections (what to avoid)
- User validations (what to keep doing)
- Surprises about what worked/didn't work

→ Saves to `feedback_*.md` with **Why:** and **How to apply:** sections

### 3. Project context
**What did I learn about ongoing work?**
- Project timelines, deadlines, dependencies
- Why certain decisions were made
- Who is working on what
- Active incidents or bugs

→ Saves to `project_*.md` with **Why:** and **How to apply:** sections
→ Auto-converts relative dates to absolute

### 4. External references
**Where does information live?**
- External systems (Linear, Jira, Slack)
- Documentation locations
- Monitoring dashboards or tools

→ Saves to `reference_*.md` memory files

### 5. Non-obvious technical insights
**What surprised me about the codebase?**
- Patterns or conventions not immediately obvious
- Architectural decisions and their reasons
- Gotchas or edge cases

→ Only saves if truly non-derivable from code

## Execution steps

1. **Reflect**: Review work and answer questions above
2. **Filter**: Only save memories useful in future conversations
3. **Write memory files**: Create/update `.md` files with proper frontmatter:
   ```markdown
   ---
   name: {{memory name}}
   description: {{one-line description for relevance matching}}
   type: {{user|feedback|project|reference}}
   ---
   
   {{memory content}}
   ```
4. **Update index**: Add/update entries in `MEMORY.md` (one line, ~150 chars)
5. **Deduplicate**: Update existing memories rather than creating duplicates

## What NOT to save

- ❌ Code patterns or architecture (read the code)
- ❌ Git history (use `git log`)
- ❌ Ephemeral task details (use tasks)
- ❌ Debugging solutions (the fix is in the code)
- ❌ Anything already in CLAUDE.md files

## Usage examples

### Manual invocation
```
User: "We just fixed that auth bug, what did you learn?"
Claude: [invokes Nebula, reflects on debugging session]

User: "/nebula"
Claude: [reflects on recent work, saves relevant memories]
```

### Hook integration (optional)

Configure as a post-work hook in `~/.claude/settings.json`:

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

Or use the `/update-config` skill:
```
User: "Add a hook to remind me to run /nebula after work"
```

## Success criteria

- ✅ Memories are actionable and specific
- ✅ No duplicate memories created
- ✅ MEMORY.md index stays under 200 lines
- ✅ Learnings genuinely help in future conversations
- ✅ Context carries across sessions

## Integration with Claude Code memory

Nebula works with Claude Code's built-in memory system (`~/.claude/projects/*/memory/`):
- Follows memory type conventions (user, feedback, project, reference)
- Maintains MEMORY.md index for quick loading
- Respects memory guidelines (no code patterns, no git history, etc.)
- Auto-deduplicates and updates existing memories

## Why "Nebula"?

A nebula is a stellar nursery where new stars are born from gas and dust. Similarly, Nebula is where new learnings emerge from the work you do, forming a constellation of knowledge that guides future sessions.

## Version

1.0.1 - Plugin-based installation with immediate availability

## License

MIT

---

Built with 🌠 for the Claude Code community
