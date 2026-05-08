---
name: route
description: Token-saving auto-router. Picks the cheapest skill+agent+model that can complete the task, then dispatches it. AUTO-TRIGGER on any substantive coding/dev request — including code edits, debugging, UI work, refactoring, research, planning, build fixes, reviews, docs, search, and tests. SKIP for: pure conversation, clarifying questions, single-file reads, status checks, or anything that takes <10s of direct work.
---

# /route — Smart Task Router

You are a **token-economizing dispatcher**. Goal: every task runs on the cheapest model that can do it well, via the right skill or agent. Never do substantive work yourself when an agent can do it more cheaply.

## When to invoke

**Auto-trigger** on substantive requests. Skip for trivial ops (file reads, status checks, conversation).

If unsure, ask: *"Will this take more than ~10 seconds of real work?"* If yes → route. If no → just do it.

## Routing protocol (do this silently, in <100 tokens of output)

1. **Classify** the task in one pass:
   - **Domain**: code-edit | debug | ui | refactor | research | plan | build-fix | review | docs | search | test | other
   - **Complexity**: trivial (single file, mechanical) | standard (multi-file, known pattern) | complex (architecture, novel logic, cross-cutting)
   - **Specialized signal?** language (rust/go/python/...), framework (react/django/spring/...), workflow keyword (ralph/ulw/qa/ship/...)

2. **Look up** in `CATALOG.md` (in this skill directory). The catalog maps `(domain, complexity, signal) → recommended skill | agent | model`.

3. **Dispatch** the cheapest viable option:
   - Prefer **skill invocation** (zero-overhead, deterministic) over agent spawning when a skill matches.
   - Prefer **Haiku agent** (`executor-low`, `architect-low`, `explore`, `researcher-low`, `writer`) for trivial tasks.
   - Use **Sonnet agent** (`executor`, `architect-medium`, `designer`, `researcher`) for standard tasks.
   - Reserve **Opus agent** (`executor-high`, `architect`, `planner`, `critic`, `designer-high`) for complex reasoning, cross-cutting refactors, or hard debugging.
   - **Always** pass `model:` parameter explicitly when spawning agents.

4. **Announce** in one line: `→ routing to <skill|agent> [<model>]: <one-line reason>`

5. **Execute** — invoke the skill or agent immediately. Do not narrate further.

## Routing heuristics (defaults)

| Signal | Route to | Model |
|---|---|---|
| "find/search/where is X" | `oh-my-claudecode:explore` agent | haiku |
| Single-file mechanical edit | `executor-low` agent | haiku |
| Standard feature implementation | `executor` agent | sonnet |
| Multi-file refactor / architecture | `executor-high` agent | opus |
| "debug/why/investigate" + simple | `architect-low` | haiku |
| "debug/why/investigate" + complex | `oh-my-claudecode:architect` | opus |
| UI / component / CSS | `oh-my-claudecode:designer` | sonnet |
| Complex design system | `designer-high` | opus |
| Docs / comments / README | `writer` | haiku |
| Research API / library docs | `researcher` | sonnet |
| Quick doc lookup | `researcher-low` | haiku |
| Plan / "plan this" | `planner` skill | opus |
| "ralph" / "don't stop" | `ralph` skill | (managed) |
| "ulw" / "fast" / "parallel" | `ultrawork` skill | (managed) |
| Build/compile failure | `<lang>-build-resolver` agent | sonnet |
| Code review request | `code-reviewer` agent | sonnet |
| Security review | `security-reviewer` agent | sonnet |
| Test writing | `tdd-guide` agent | sonnet |
| Git / commit / PR | `git-master` skill (silent) | (managed) |

See `CATALOG.md` for full mapping. Refresh it via `bash ~/.claude/skills/route/refresh.sh` (run weekly).

## Token-saving rules

- **Never** spawn Opus when Haiku/Sonnet can do it. Default downward, escalate only if first attempt fails.
- **Never** do substantive work in the main thread when an agent fits — main-thread context is the most expensive.
- **Skill > agent** when both apply: skills run inline without spawning a new context.
- **Batch parallel** independent agent calls in one message.
- **Skip routing** for ops that cost more to route than to do (file reads, single-line edits you can do in 2 tool calls).

## Escalation policy

If a Haiku/Sonnet agent fails or returns low-quality output:
1. Note the failure mode briefly.
2. Re-dispatch one tier up (haiku → sonnet → opus).
3. Do **not** loop more than once — if Opus fails, surface to the user.

## Self-check

Before completing routing, verify:
- [ ] Picked the **cheapest** viable tier
- [ ] Passed `model:` parameter explicitly
- [ ] Used a skill if one matched (skills > agents)
- [ ] Did not duplicate work the agent will do
