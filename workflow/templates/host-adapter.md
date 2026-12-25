# cflow Host Adapter

User-level machine configuration for cflow. Keep credentials and
tokens out of this file. Record only capabilities confirmed on this machine.

Use defaults only for new, unset preferences; preserve existing settings. Omit
unused optional fields and sections rather than treating this template as a
questionnaire. Replace the disabled receipt value with a canonical absolute
user-local data path only after explicit opt-in: a private folder outside this package and
any project.

- Canonical package root: `<absolute path>`
- Activation mode: `<on-demand | always-on>`
- Completion receipt store: `disabled`
- Issue tracker, optional: `<Linear, GitHub Issues or another, and its team or project>`
  (omission: never file issues)

## Hosts

Repeat this block for each enabled host.

### `<host-id>`

- Persistent kernel: `<confirmed active owner and scope -> references/KERNEL.md | not registered (on-demand)>`
- Skill discovery: `<confirmed link or configured path to the canonical package>`
- Fresh context: `<supported launch method | unavailable>`
- Native isolated agent: `<launch without author/review history | unavailable>`
- Resume: `<supported method | unavailable>`
- Structured output: `<confirmed command shape | unavailable>`
- Profiles:
  - `<profile-name>`: model `<exact host model ID>`; reasoning/variant
    `<exact supported value or host default>`

## Workload preferences

Fill in only the roles you want to fix. A range lets the agent pick the lightest profile
that fits; name what calls for the stronger one. `inherit` for inner review means the
author's own app, model and effort in a fresh context.

- Coordination: `<fixed host/profile | allowed profiles; selection conditions>`
- Planning/specification: `<fixed host/profile | allowed profiles>`
- Explore/Spec override, when needed: `<allowed profiles; selection conditions>`
- Implementation: `<fixed host/profile | allowed profiles>`
- Inner review: `<inherit | fixed host/profile | allowed profiles>`
- Author-profile inner overrides, when needed: `<author host/profile -> reviewer host/profile>`
- Evidence helper: `<disabled | host/profile>`
- Usual final review, optional: `<full | focused>` (omission: `full`). It covers own work and
  other people's pull requests; add `Usual review of others' pull requests` to set them apart

## Outer gates

- Policy: `<broad | selective | by-request>` (default: `selective`)
- Outer timing, optional: `<after-inner | concurrent>` (omission: `after-inner`)
- Timing overrides, when needed: `<explicit route -> after-inner | concurrent>`
- Reviewer choice: `<prefer-different-host | ordered>`
- Ordered outer-review profiles: `<host/profile, ...>`
- Author-specific eligible profiles, when needed: `<author host -> ordered profiles; optional ordinary/complex tiers>`
- Exclusions, when needed: `<author host -> excluded reviewer hosts/models>`
- Same-host fresh-context fallback: `<allowed | disallowed>`
- Outer-spec override: `<inherit | policy and profiles>`

`WORKFLOW.md` defines the modes and which setting wins. An author-specific list replaces the
global one, and a fallback never adds a reviewer you left off it.
