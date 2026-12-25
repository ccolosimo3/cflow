---
name: full-spectrum-review
description: Sweep a committed change with seven fresh read-only agents, each hunting one family of bugs, then confirm or refute their candidates with one fresh verifier. The full final review. Use when `final-review` or `WORKFLOW.md` calls for it, or when the operator asks for a full-spectrum or multi-lens review of a branch, range, or work item; not as a replacement for inner or outer gates. For someone else's PR, use `review-pr`.
metadata:
  opencode/autoinvoke: true
---

# Full Spectrum Review

A general-purpose review tends to find the same obvious issues every time and
miss whole classes of bugs. This sweep spreads coverage on purpose: seven agents
each investigate one bug family from `lenses.md` in depth, then one fresh
verifier confirms or refutes what they found, using disposable probes where
source alone cannot settle a candidate.

It is advisory, and does not replace or satisfy inner or outer review. The invoking
agent coordinates and does not judge findings itself.

Do not use it for specs or uncommitted work, or because another phase thinks more review
might help. Once it's asked for, the size is settled: never send the work back to
`final-review`.

## Authorities and scope

If you found this skill through a link, resolve its real folder first; the paths below
start there.

Read `../../references/KERNEL.md`, `../../references/WORKFLOW.md`,
`../../references/REVIEW.md`, and `../../references/TESTING.md`, plus
repository instructions and the adapter. Resolve profiles through
`../../HOST.local.md` when present; load `../../references/FRONTEND.md` only
for UI scope. Stop if an applicable authority is unavailable.

Selection by the operator, `WORKFLOW.md`, `final-review` or `review-pr` authorizes a bounded fan-out
for each named target: one agent per selected lens and one verifier, each launched
once, plus one recovery launch per unavailable agent under `REVIEW.md`. Subscription usage
needs no further approval; metered usage needs its spend bound first. A re-run
needs a new operator selection. Anything beyond that stays gated by `KERNEL.md`.

## Inputs

- **Target id:** a short slug that names the output folder, such as `pr123`.
- **Checkout, base, and tip:** freeze them before dispatch. For a local branch,
  use a clean committed tip and the base from repository instructions, or an
  explicitly selected range. For a PR, read its base and head SHAs with
  read-only commands and follow `review-pr`'s checkout rule: the coordinator
  alone makes the head readable in the clean checkout or a review worktree it
  owns. Every agent reviews the same `git diff <merge-base>...<tip>`.
- **QA, when this is the final review of our own work:** the `qa` report on this
  version, by an agent that didn't build it. If there isn't one, run `qa` first, unless
  `WORKFLOW.md` skips it. Read it with the sweep's report, and keep it from the lens
  agents.
- **Goal:** a file holding the raw goal and acceptance, such as the PR
  description and linked issue acceptance, or the work item's ask and
  acceptance. Leave out prior review findings and verdicts, and the author's QA and test
  results.

Keep source, repository, and tracker state read-only throughout. Default to all
seven lenses; the operator may select a subset or add one. A repository may add
lenses through its adapter or review guidance; include them only when the
operator or adapter selects them.

Several targets can run at once, each in its own checkout. Start the next one when the
machine has room.

## Profiles and routes

Resolve one profile for the lens agents and the verifier: a current-session
operator choice, then a full-spectrum preference in `HOST.local.md`, otherwise
the invoking host's profile. Resolve it to an exact host, model, and effort
through the adapter's catalog, and launch through a capability that host
supports:

- **Native route:** the profile belongs to the invoking host, and that host can
  launch isolated agents with the profile's model and effort, as
  `HOST.local.md` records.
- **CLI route:** a Codex profile otherwise, for example from Claude Code, or
  from Codex when native subagents are unavailable or headless work is
  requested. Use this skill's `scripts/run.sh all` from a shell that can run the
  Codex CLI with network access.
- **Other CLI:** a profile on another host gets the prepared prompts through
  that host's fresh-context CLI shape in `HOST.local.md`.

If no route can launch the selected profile, report that limitation instead of
substituting another profile.

On the CLI route, pass the profile's model and effort with `-m` and `-e`, and run it in the
background where the host can. `scripts/run.sh -h` lists the options.

When the operator selects more than one configured profile, alternate them across lenses
with `-L`, or pick the verifier's with `-V`. Relaunch a lens with its original profile from
`run.log`.

For the native route, `scripts/run.sh lenses -p` writes one
`lens-<n>.prompt.md` per lens and launches nothing. Give each prompt to one
fresh agent with no inherited conversation history; the prompt is the whole
payload. It has each agent save its own report as `lens-<n>.md` in the output folder, the
one file it may write. Don't retype, shorten or merge them; if one couldn't save, save its
answer word for word. Then `scripts/run.sh verify -p` writes `verifier.prompt.md` from
those files; launch the verifier the same way, and it saves `REPORT.md`. The
prompts carry the read-only rules; the verifier needs a context that can run
disposable checks. If a native agent's isolation cannot be confirmed, use a CLI
process instead.

## Verification

Collect every lens report on the unchanged tip, then launch one fresh verifier with the
prompt `scripts/run.sh verify` writes. That prompt owns how candidates are refuted, scored
on `risk-grid.md`, and given an action.

## Output

The output folder defaults to
`${TMPDIR:-/tmp}/full-spectrum-review/<id>-<first 12 of tip>`. Pass `-o` to keep
it with the work item's evidence, and the same `-o` to every stage. Give each new
review a fresh folder; reuse one only for its own later stages or a retry. It holds
`GOAL.md`, `lens-<n>.prompt.md`, `lens-<n>.md`, `verifier.prompt.md`, and
`REPORT.md`, plus the CLI route's `*.jsonl`, `*.stderr`, `*.thread`, and
`run.log`. These are scratch under `PLANNING.md`; keep the findings, target,
and profile in the existing evidence owner.

`REPORT.md` holds the target, the findings, what was refuted and why, the proof, and a line
for each lens. Findings run blocking first, then by score, as `[score likelihood×impact]
path:line | lens | issue | trigger | impact | fix | action`. Read the action from its column,
since an override can block a low score.

The CLI route always checks the checkout after the verifier, even when no
report came back, and appends that state to `REPORT.md`. It exits non-zero
when a lens or the verifier returned nothing (relaunch that lens once with
`lenses -l <n>`, then run `verify`) or when the verifier left the checkout
dirty or moved HEAD. Inspect a dirty checkout and remove only the run's own
probe files. After a native verifier, check `git status` yourself.

## Using the result

The report is challenger evidence, never a verdict. Its actions are
recommendations; the owner of the consuming review validates and calibrates
every item.

- **`review-pr`:** it says when to start the sweep and what to do with the report. A
  verifier probe can serve as the falsifying check when it is decisive.
- **Own-work gates:** do not show the sweep to any reviewer's initial blind pass.
  Return confirmed findings to the change's author; fixes follow the ordinary
  own-work route back to the same reviewers.

Apply any operator finding-calibration preference before presenting findings.
The operator may select a re-run of the lenses a fix touches.

When a later review by a teammate or tool catches a bug class this sweep missed,
propose to the operator an entry in the repository's curated review lessons or
a new prompt for the matching lens in `lenses.md`.

## Cost

- Eight fresh agent runs per target by default (seven lenses and the verifier),
  at the selected effort, plus the verifier's focused tests.

## Credit

Adapted from Bryan Walsh's `full-spectrum-review` skill (shared Nov 3, 2026)
and risk grid (Oct 15, 2026). `lenses.md` is his text except one added lens 6
prompt and an added lens 7 (shape); `risk-grid.md` is his text. The CLI
runner, routes, verifier probe and post-check rules were added here.
