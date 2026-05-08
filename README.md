<div align="center">

# 🪙 stingyclaude

**A token-saving auto-router for Claude Code.**

*If you're poor, use this skill.*

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude%20Code-Skill-7c3aed)](https://docs.claude.com/claude-code)
[![Auto-Trigger](https://img.shields.io/badge/Auto--Trigger-Enabled-22c55e)]()

</div>

---

## What it does

`stingyclaude` adds a single global skill — **`route`** — that automatically picks the **cheapest model** capable of finishing your task, and dispatches it to the right specialist agent.

No more burning Opus tokens to rename a variable. No more babysitting model selection. Just type your request and let the router do the math.

```
User:  "fix the typo in Hero.tsx"
Route: → routing to executor-low [haiku]: trivial single-file edit
```

```
User:  "refactor the auth middleware"
Route: → routing to executor-high [opus]: cross-cutting refactor
```

```
User:  "where is signIn defined?"
Route: → routing to explore [haiku]: read-only lookup
```

---

## Why

Claude Code spawns a fresh context for every agent. The main thread is the **most expensive** place to do work. And Opus costs ~5× Sonnet, ~15× Haiku.

If you don't route, you pay full price for everything.

**`route` enforces three rules:**

1. **Skill > agent > main thread** — skills run inline, no new context.
2. **Default downward** — try Haiku first, escalate only on failure.
3. **Always pass `model:` explicitly** — never let an agent default to whatever's at the top of the stack.

The result: dramatically lower spend on the boring 80% of tasks, full Opus reasoning reserved for the hard 20%.

---

## Install

```bash
git clone https://github.com/LVXCAS/stingyclaude.git
cp -r stingyclaude/skills/route ~/.claude/skills/route
```

That's it. Restart Claude Code (or `/doctor`) and the skill is live.

To verify:

```bash
ls ~/.claude/skills/route/
# CATALOG.md  INVENTORY.md  SKILL.md  refresh.sh
```

---

## How it works

```
┌─────────────────────────────────────────────────────────────┐
│  Your task                                                  │
│      ↓                                                      │
│  [classify]  domain × complexity × language signal          │
│      ↓                                                      │
│  [lookup]    CATALOG.md → cheapest viable route             │
│      ↓                                                      │
│  [dispatch]  skill | haiku-agent | sonnet-agent | opus      │
│      ↓                                                      │
│  [escalate]  if first tier fails, climb one level (max 1×)  │
└─────────────────────────────────────────────────────────────┘
```

### Tier table (defaults)

| Tier | Model | Use for |
|---|---|---|
| 🥇 **Tier 1** | Haiku  | mechanical edits, lookups, quick docs, formatting, simple debug |
| 🥈 **Tier 2** | Sonnet | feature work, code review, UI components, build fixes, research |
| 🥉 **Tier 3** | Opus   | architecture, cross-cutting refactors, hard debugging, planning |

### What auto-triggers

✅ Substantive coding work (edits, debug, UI, refactor, research, planning, build fixes, reviews, docs, search, tests)

❌ Trivial ops (file reads, status checks, conversation, single-line answers)

The router is meant to be invisible. You shouldn't notice it — except in your bill.

---

## Files

| File | What it does |
|---|---|
| `skills/route/SKILL.md` | The skill itself — auto-trigger description + routing protocol |
| `skills/route/CATALOG.md` | Pattern → skill/agent/model mapping (edit this to customize) |
| `skills/route/refresh.sh` | Regenerates `INVENTORY.md` from your installed skills + agents |

---

## Maintenance

Skills and agents change. Refresh the inventory weekly (or after installing new skills):

```bash
bash ~/.claude/skills/route/refresh.sh
```

Then peek at `CATALOG.md` and add any new patterns you want routed. The catalog is **human-edited** — that's a feature. You decide what's worth Opus and what isn't.

---

## Customize

Want every TypeScript fix to go through Sonnet, not Haiku? Edit `CATALOG.md`:

```md
| TS / JS quick fix | `executor` | sonnet |
```

Want Opus reserved only for explicit `complex:` prefix? Add to `SKILL.md`:

```md
- Default to sonnet unless the user prefixes the task with `complex:`.
```

The skill is plain markdown. No build step, no config file, no daemon. Edit and it's live next turn.

---

## Philosophy

> The cheapest token is the one you don't spend.

Most coding tasks don't need Opus. Most don't even need Sonnet. But if you don't have a router, you pay top-tier prices for bottom-tier work.

`stingyclaude` is a 200-line markdown file that pays for itself in one afternoon.

---

## License

MIT — see [LICENSE](./LICENSE).

---

<div align="center">

**Made for the cost-conscious. Built on Claude Code.**

</div>
