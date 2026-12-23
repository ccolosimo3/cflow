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
- **Docs and wording** skip QA and the final review.
- **Someone else's pull request** goes to `review-pr`, which reviews it alone, with one
  challenger, or with the full sweep.

`references/WORKFLOW.md` owns the details.

## Package

- `references/` — portable kernel, workflow, planning, testing, and review
  authorities, plus the optional completion-receipt contract;
- `skills/` — natural-language workflow entrypoints, internal review controls,
  compact advisory guidance, and focused explanation utilities;
- `templates/` — user host and repository adapters plus PR-body shape;
- `docs/SETUP.md` — installation, host configuration, and uninstall guidance.
- `THIRD_PARTY_NOTICES.md` — attribution for adapted third-party guidance.

Skills resolve shared files relative to this package. Keep one canonical local
checkout and expose its skills through links or configured discovery paths rather
than maintaining copied folders.

Completion receipts are disabled by default and require explicit opt-in to a
private user-level store. When enabled, each finished item appends one line: who
built and reviewed it, what reviews sent back, and what was redone. Receipts never
certify or block work. See `references/RECEIPTS.md`.

Clear ordinary language can select the matching user-facing workflow entrypoint,
while setup and review-control skills remain explicit/internal.
`typescript-engineering`, `technical-writing`, `blast-radius`, `how`, `why`, and
`show-me` may be selected automatically when their narrow descriptions match.
`bro` and `align` are explicit operator utilities. Use `align` to check the agent's
understanding of your goal, underlying problem, and material assumptions.
Skill discovery cannot manufacture operator intent, expand scope, chain phases,
grant authority, or claim fresh-context independence.

## Start

1. Put this package at one stable path; the default is
   `~/.agents/workflow`.
2. Ask an existing agent to read `skills/setup-workflow/SKILL.md` by path and run
   its read-only capability and collision audit.
3. Setup briefly explains the workflow and proposes settings using your current
   confirmed host/model profile: `on-demand` for a trial or `always-on` for daily
   use, with `selective` outer review after inner approval. Answer only missing
   choices; advanced options can wait and existing preferences are preserved.
4. Review and approve setup's exact activation, discovery, adapter, and
   replacement preview.
5. Let setup verify automatic advisory and user-facing discovery, control-plane
   entrypoints that owning phases can invoke by name but description matching
   cannot select, and shared references without a model call, plus
   the persistent kernel only in always-on mode; then add a short repository
   adapter from `templates/repo-adapter.md` if wanted.
6. Open a fresh session and request the wanted work naturally or invoke its
   entrypoint explicitly.

See [setup and uninstall](docs/SETUP.md) for host-specific details.

An approved replacement cutover points host discovery only to the canonical
installation. Superseded workflow registrations do not remain active after the
operator validates and finalizes cutover.

Switching modes changes only cflow's own persistent kernel routes and the matching
activation/kernel records in `HOST.local.md`. The package, explicit entrypoints,
other preferences, and repository setup remain in place.
