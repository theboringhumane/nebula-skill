# Nebula Usage Examples

Real-world examples of Nebula capturing learnings from various scenarios.

## Example 1: Bug Fix Session

### Scenario
User reports auth tokens expiring too quickly. Claude investigates, finds 5-minute TTL, increases to 60 minutes.

### User Response
```
User: "No, don't just increase the TTL. Add refresh token logic instead. 
      Short-lived access tokens are a security best practice."
```

### Nebula Reflection

**Question**: What did I learn about how to approach work?
- User prefers security-first approaches even when inconvenient
- Increasing timeouts to "fix" expiry is wrong approach
- Refresh token pattern is preferred for auth flows

**Memory Saved**: `feedback_auth_security.md`
```markdown
---
name: auth_security_first
description: Prefer refresh tokens over long TTLs for authentication
type: feedback
---

Prefer security-first auth patterns over convenience shortcuts.

**Why:** User corrected approach of increasing token TTL to fix timeout issues. 
Security best practices (short-lived access tokens + refresh tokens) take 
precedence over simpler solutions.

**How to apply:** When dealing with auth token expiry, implement refresh token 
flow rather than extending TTLs. In general, favor security over convenience 
in authentication flows.
```

---

## Example 2: Project Context Discovery

### Scenario
While adding a feature to user service, user mentions not to touch auth middleware.

### User Response
```
User: "Don't modify the auth middleware - legal flagged it for compliance issues.
      We're doing a full rewrite due by end of month."
```

### Nebula Reflection

**Question**: What did I learn about ongoing work?
- Auth middleware has compliance issues flagged by legal
- Full rewrite in progress
- Deadline: end of month (2026-04-30)
- Should avoid modifying it

**Memory Saved**: `project_auth_rewrite.md`
```markdown
---
name: auth_middleware_rewrite
description: Auth middleware rewrite in progress due to compliance, deadline 2026-04-30
type: project
---

Auth middleware rewrite in progress - avoid modifications.

**Why:** Legal flagged current auth middleware for compliance issues around 
session token storage. Full rewrite scheduled to address compliance requirements.
Deadline: 2026-04-30.

**How to apply:** Do not modify existing auth middleware code. Route any auth-related 
changes through the rewrite effort. Scope decisions should favor compliance over 
ergonomics. If auth changes are needed before deadline, consult user first.
```

---

## Example 3: External Reference Learning

### Scenario
During debugging, user checks a Grafana dashboard and mentions it's the primary oncall monitoring.

### User Response
```
User: "Check grafana.internal/d/api-latency - that's what oncall watches.
      If you're touching request handling, changes will show up there."
```

### Nebula Reflection

**Question**: Where does information live?
- Grafana dashboard at grafana.internal/d/api-latency
- Primary oncall monitoring tool
- Shows API latency metrics
- Relevant when modifying request handling code

**Memory Saved**: `reference_oncall_monitoring.md`
```markdown
---
name: oncall_latency_dashboard
description: Grafana dashboard grafana.internal/d/api-latency is primary oncall monitor
type: reference
---

**Grafana dashboard**: `grafana.internal/d/api-latency`

Primary oncall monitoring dashboard for API latency. Changes to request handling 
code will be visible here. Check this dashboard when:
- Modifying request path code
- Optimizing API endpoints
- Investigating latency issues
- Making changes that could affect response times
```

---

## Example 4: User Expertise Discovery

### Scenario
First conversation with a new user. They ask Claude to explain a Go concurrency issue.

### User Response
```
User: "I've been writing Go for 10 years but this is my first time touching 
      the React side of this repo. Can you explain how the frontend state 
      management works?"
```

### Nebula Reflection

**Question**: What did I learn about the user?
- Deep Go expertise (10 years)
- New to React and this project's frontend
- Needs frontend concepts explained
- Can use backend analogies for explanations

**Memory Saved**: `user_profile.md`
```markdown
---
name: user_technical_profile
description: Senior Go engineer (10yrs), new to React/frontend in this project
type: user
---

**Role**: Senior software engineer
**Expertise**: 
- Deep Go experience (10+ years)
- New to React and this project's frontend

**How to communicate**:
- No need to explain Go concepts or backend patterns
- Frame frontend explanations in terms of backend analogues
- Can use advanced Go patterns without explanation
- Provide more context for React/frontend decisions
```

---

## Example 5: Non-Obvious Technical Insight

### Scenario
While adding a feature, Claude discovers an unusual pattern in error handling.

### Discovery
```go
// All errors in this service are wrapped with correlation IDs BEFORE logging
// This seemed redundant until discovering the centralized log aggregation
// strips context from errors, so correlation ID in error message is critical
```

### Nebula Reflection

**Question**: What surprised me about the codebase?
- Errors are wrapped with correlation IDs before logging
- Seems redundant but serves a specific purpose
- Centralized logging strips context from error objects
- Correlation ID in message is only way to trace across services

**Should this be saved?** 🤔

**Decision**: NO - This is a code pattern that can be discovered by reading the code. 
The correlation ID wrapping pattern is visible, and the comment explains why. 
Future sessions can learn this by reading the codebase.

**Alternative**: If this pattern was NOT documented in comments and user had to 
explain it, THEN it would be worth saving as a project memory about undocumented 
conventions.

---

## Example 6: Multiple Learnings in One Session

### Scenario
Pair programming session fixing a production incident.

### User Feedback Throughout Session
```
User: "Check #incidents-prod slack channel for latest updates"
User: "No, we always create a post-mortem doc in Notion after P0 incidents"
User: "Good call on the fix, but run it by Sarah first - she's on-call this week"
User: "Perfect, yeah keep those atomic commits, makes rollback easier"
```

### Nebula Reflection

**Learnings**:
1. ✅ Reference - #incidents-prod Slack channel for incident updates
2. ✅ Project - Sarah is on-call this week
3. ✅ Reference - Post-mortem docs go in Notion after P0 incidents
4. ✅ Feedback - User prefers atomic commits for easier rollback

**Memories Saved**:

`reference_incident_workflow.md`:
```markdown
---
name: incident_communication_workflow
description: Incident updates in #incidents-prod Slack, post-mortems in Notion
type: reference
---

**Incident communication**:
- Real-time updates: #incidents-prod Slack channel
- Post-mortems: Notion (created after P0 incidents)

Check Slack channel for latest incident status before/during production fixes.
```

`project_oncall_schedule.md`:
```markdown
---
name: current_oncall_engineer
description: Sarah is on-call engineer this week (2026-04-14 week)
type: project
---

Current on-call engineer: Sarah (week of 2026-04-14)

**Why:** Need approval for production fixes during oncall rotation.

**How to apply:** Run production fixes by Sarah before deploying this week.
Update this memory when oncall rotates.
```

`feedback_commit_style.md`:
```markdown
---
name: prefer_atomic_commits
description: Keep commits atomic for easier rollback in production
type: feedback
---

Keep commits atomic rather than bundling multiple changes.

**Why:** User validated atomic commit approach during incident fix - makes
rollback easier when production fixes need to be reverted quickly.

**How to apply:** When making production fixes or risky changes, prefer
multiple small commits over one large commit. Each commit should be
independently revertable.
```

---

## Tips for Effective Nebula Use

### When to invoke
- ✅ After user corrections/feedback
- ✅ After learning project context
- ✅ After debugging sessions with insights
- ✅ When user mentions external systems/tools
- ❌ After trivial changes (typo fixes, formatting)
- ❌ After only reading code (no new learning)

### What makes a good memory
- ✅ Specific and actionable
- ✅ Includes the "why" behind the learning
- ✅ Can't be derived from reading code
- ✅ Useful across multiple future sessions
- ❌ Vague or generic ("user likes clean code")
- ❌ Already documented in codebase
- ❌ Ephemeral (only relevant to current task)

### Deduplication strategy
Before creating a new memory:
1. Check existing memories in MEMORY.md
2. If similar memory exists, update it instead
3. If memory has become outdated, update or remove it
4. Keep MEMORY.md index under 200 lines by merging related learnings

---

Built with 🌠 by [@theboringhumane](https://github.com/theboringhumane)
