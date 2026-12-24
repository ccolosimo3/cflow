# cflow package overview

This folder is the whole package: one shared set of planning, building, testing and
review rules, and the skills that use them. You choose the apps, the models and how much
extra review you want. The [front page](../README.md) explains what it does and how to
start.

It's installed once, in a place that doesn't move, and each app links to it. Use it only
when you ask for it, or load its core rules in every session. Project facts stay in each
project, in a small adapter.

## Workflow

```text
plan -> explore or spike, when needed -> spec -> spec review
     -> build -> inner code review -> outer code review, when there's real risk
     -> QA -> final review, focused or full
     -> draft pull request -> a person you pick reviews it
```

- **Planning and building** usually stay in the same task. Bigger projects can hand work
  to other agents.
- **Inner review** is part of finishing a spec or a build, and always starts fresh.
- **Outer review** is a second reviewer: `broad`, `selective` (default) or `by-request`.
- **QA** (`qa`) is a fresh agent that didn't build it, using the finished version. It's
  sized to the change. `qa` can also check a whole area on its own.
- **The final review** is one last look at the whole change: focused (`review-delivery`),
  or full (`full-spectrum-review`) when a mistake could cost people money, data or access,
  or the change is too big for one reader. It starts by asking for the QA report.
- **Docs and wording** in a code project skip QA and the final review, except a deck or
  document for customers.
- **Someone else's pull request** goes to `review-pr`, which reviews it alone, with one
  challenger, or with the full sweep.

`references/WORKFLOW.md` owns the details.

## Package

- `references/` — portable kernel, workflow, planning, testing, and review
  authorities, plus the optional completion-receipt contract;
- `skills/` — natural-language workflow entrypoints, internal review controls,
  compact advisory guidance, and focused explanation utilities;
- `templates/` — user host and repository adapters plus PR-body shape;
- `docs/SETUP.md` — the steps agents follow to install, update, and remove it;
- `docs/OTHER-AIS.md` — how agents add ChatGPT, Gemini or Claude as a reviewer or worker.
- `THIRD_PARTY_NOTICES.md` — attribution for adapted third-party guidance.

Skills resolve shared files relative to this package. Keep one canonical local
checkout and expose its skills through links or configured discovery paths rather
than maintaining copied folders.

Completion receipts are disabled by default and require explicit opt-in to a
private user-level store. When enabled, each finished item appends one line: who
built and reviewed it, what reviews sent back, and what was redone. Receipts never
certify or block work. See `references/RECEIPTS.md`.

Clear ordinary language can select the matching user-facing workflow entrypoint,
while review-control skills remain internal.
`typescript-engineering`, `technical-writing`, `blast-radius`, `how`, `why`, and
`show-me` may be selected automatically when their narrow descriptions match.
`bro` and `align` are explicit operator utilities. Use `align` to check the agent's
understanding of your goal, underlying problem, and material assumptions.
Skill discovery cannot manufacture operator intent, expand scope, chain phases,
grant authority, or claim fresh-context independence.

## Start

Give an agent this repository's link and say "set this up". It follows
`skills/setup-workflow/SKILL.md`, using the steps in [`docs/SETUP.md`](docs/SETUP.md). The
same skill changes a setting, updates the package or removes it, in plain words.
