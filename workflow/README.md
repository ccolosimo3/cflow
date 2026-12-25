# cflow package overview

This folder is the whole package: one shared set of planning, building, testing and
review rules, and the skills that use them. It's installed once, in a place that doesn't
move, and each app links to it. Its core rules load in every session, or only when you ask.
Project facts stay in each project, in a small adapter.

## Workflow

```text
plan -> explore or spike, when needed -> spec -> spec review
     -> build -> inner code review -> outer code review, when there's real risk
     -> QA -> final review, focused or full
     -> draft pull request -> a person you pick reviews it
```

- **Inner review** is the code or spec review that nearly all work gets, always by a fresh
  agent.
- **Outer review** is a second reviewer: `broad`, `selective` (default) or `by-request`.
- **Someone else's pull request** goes to `review-pr`. A code change gets the full review and
  `qa`, unless one look settles it, and it tries to disprove a finding before suggesting it.

The [front page](../README.md) explains each step, and `references/WORKFLOW.md` owns the
details.

## Package

- `references/` — portable kernel, workflow, planning, testing, and review
  authorities, plus the optional completion-receipt contract;
- `skills/` — natural-language workflow entrypoints, internal review controls,
  compact advisory guidance, and focused explanation utilities;
- `templates/` — user host and repository adapters plus PR-body shape;
- `docs/SETUP.md` — the steps agents follow to install, update, and remove it;
- `docs/OTHER-AIS.md` — how agents add ChatGPT, Gemini or Claude as a reviewer or worker;
- `THIRD_PARTY_NOTICES.md` — attribution for adapted third-party guidance.

Skills find shared files relative to this package, so link to it rather than copying
folders.

**Receipts** are off unless you give them a private folder. Then each finished item adds
one line: who built and reviewed it, what reviews sent back, what was redone, and what got
in the way. They never certify or block work. See `references/RECEIPTS.md`.

Clear ordinary language can select the matching user-facing workflow entrypoint,
while review-control skills remain internal.
`typescript-engineering`, `technical-writing`, `blast-radius`, `how`, `why`, and
`show-me` may be selected automatically when their narrow descriptions match.
`bro` and `align` are explicit operator utilities. Use `align` to check the agent's
understanding of your goal, underlying problem, and material assumptions.
Skill discovery cannot manufacture operator intent, expand scope, chain phases,
grant authority, or claim fresh-context independence.
