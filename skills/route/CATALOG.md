# Route Catalog

Auto-generated. Refresh: `bash ~/.claude/skills/route/refresh.sh`
Last refresh: 2026-05-08

## Tier 1 — Haiku (cheapest, use first when applicable)

| Pattern | Route | Type |
|---|---|---|
| Find file/symbol/keyword | `oh-my-claudecode:explore` | agent |
| Single-line / mechanical edit | `oh-my-claudecode:executor-low` | agent |
| Quick architectural lookup | `oh-my-claudecode:architect-low` | agent |
| Quick docs / API lookup | `oh-my-claudecode:researcher-low` | agent |
| Simple styling / UI tweak | `oh-my-claudecode:designer-low` | agent |
| README / comments / docstrings | `oh-my-claudecode:writer` | agent |
| Save note / memory | `oh-my-claudecode:note` | skill |

## Tier 2 — Sonnet (default for standard work)

| Pattern | Route | Type |
|---|---|---|
| Standard feature implementation | `oh-my-claudecode:executor` | agent |
| Multi-file search with reasoning | `oh-my-claudecode:explore-medium` | agent |
| Code review | `code-reviewer` | agent |
| Security review | `security-reviewer` | agent |
| TDD / test writing | `tdd-guide` | agent |
| UI component / page | `oh-my-claudecode:designer` | agent |
| Library / API research | `oh-my-claudecode:researcher` | agent |
| Visual / image / PDF analysis | `oh-my-claudecode:vision` | agent |
| CLI / interactive testing | `oh-my-claudecode:qa-tester` | agent |
| Debug medium complexity | `oh-my-claudecode:architect-medium` | agent |
| Build error (lang-specific) | `<lang>-build-resolver` | agent |
| Code review (lang-specific) | `<lang>-reviewer` | agent |
| DB / SQL review | `database-reviewer` | agent |
| E2E test generation | `e2e-runner` | agent |
| Doc lookup via Context7 | `docs-lookup` | agent |
| Refactor / dead code removal | `refactor-cleaner` | agent |
| Browse / scrape web | `browse` / `scrape` | skill |
| Run tests + fix loop | `qa` | skill |
| Ship / deploy | `ship` / `land-and-deploy` | skill |

## Tier 3 — Opus (reserve for hard problems)

| Pattern | Route | Type |
|---|---|---|
| Complex multi-file refactor | `oh-my-claudecode:executor-high` | agent |
| Hard architecture / design | `oh-my-claudecode:architect` | agent |
| Strategic planning / new feature | `oh-my-claudecode:planner` | agent / skill |
| Plan critique | `oh-my-claudecode:critic` | agent |
| Pre-planning analysis | `oh-my-claudecode:analyst` | agent |
| Complex UI system | `oh-my-claudecode:designer-high` | agent |
| Hard debugging / root cause | `oh-my-claudecode:architect` | agent |

## Workflow skills (model-managed)

| Trigger | Skill |
|---|---|
| "ralph" / "don't stop" / "must complete" | `oh-my-claudecode:ralph` |
| "ulw" / "fast" / "parallel" / "ultrawork" | `oh-my-claudecode:ultrawork` |
| "plan this" / broad request | `oh-my-claudecode:planner` |
| "ralplan" | `oh-my-claudecode:ralplan` |
| "qa" / "test app" | `oh-my-claudecode:ultraqa` or `qa` |
| "investigate" / "root cause" | `investigate` |
| Git / commit / PR | `oh-my-claudecode:git-master` |
| UI/UX work | `oh-my-claudecode:frontend-ui-ux` |
| "deepsearch" / thorough search | `oh-my-claudecode:deepsearch` |
| "analyze" deeply | `oh-my-claudecode:analyze` |
| "review plan" | `oh-my-claudecode:review` |
| Pause / save context | `context-save` |
| Resume context | `context-restore` |

## Language → resolver/reviewer

| Language | Build resolver | Reviewer |
|---|---|---|
| Rust | `rust-build-resolver` | `rust-reviewer` |
| Go | `go-build-resolver` | `go-reviewer` |
| Python | — | `python-reviewer` |
| Java / Spring | `java-build-resolver` | `java-reviewer` |
| Kotlin | `kotlin-build-resolver` | `kotlin-reviewer` |
| C++ | `cpp-build-resolver` | `cpp-reviewer` |
| TS / JS | `build-error-resolver` | `code-reviewer` |

## Decision shortcuts

- **"Where/what/find X"** (read-only): → `explore` (haiku). Don't escalate unless multi-pass needed.
- **"Fix this typo/import/rename"**: → `executor-low` (haiku).
- **"Add feature X to Y"** (clear scope): → `executor` (sonnet).
- **"Refactor the auth system"** (cross-cutting): → `executor-high` (opus) or `planner` first.
- **"Why is X failing?"**: try `architect-low` (haiku) first; escalate to `architect` (opus) if root cause unclear.
- **"Build is broken"**: → `<lang>-build-resolver` (sonnet, surgical fix).
- **"Review my changes"**: → `code-reviewer` or `<lang>-reviewer` (sonnet).
- **"Plan a new feature"**: → `planner` skill (opus, interview workflow).
