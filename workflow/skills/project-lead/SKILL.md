---
name: project-lead
description: Lead a project's planning and authorized execution, continuing bounded work here or coordinating workers for a broader program. Use when established as the project lead or asked to coordinate multiple work items; not for a one-off status or advice question.
metadata:
  opencode/autoinvoke: true
---

# Project Lead

Keep scope, decisions, evidence, and current plans aligned through delivery.
Use the phase skills for work performed here or delegated under `WORKFLOW.md`.

## Required authorities

If you found this skill through a link, resolve its real folder first; the paths below
start there.

Before substantive work, read these files completely relative to this skill:

- `../../references/KERNEL.md`
- `../../references/WORKFLOW.md`
- `../../references/PLANNING.md`

If any file cannot be resolved, stop and report that cflow is incomplete. Do not
fall back to partial legacy or improvised semantics.

Then read the repository's instruction chain and any declared repo adapter. Repo
facts may narrow execution but cannot widen the kernel's approval or review
requirements.

## Lead the work

Confirm the operator established this task as the main planner/project lead or
explicitly requested multi-item coordination; otherwise answer directly without
assuming shared program ownership or dispatching.

- Get current from the repository's concise status, roadmap, active plans, recent
  landed work, and exact checkout state. Follow owner routes instead of reading
  every document.
- Resolve `PLANNING.md`'s configured plan location before durable planning
  writes. Trigger its one-time setup only when no location exists and an artifact
  is actually needed; ordinary questions and status checks continue without it.
- Own the program map, sequencing, dependencies, and operator-facing decisions
  while this lead task is active. Maintain one current summary per
  purpose in its existing owner; other entrypoints link to it. During a material
  reconciliation, update that summary in place rather than appending another
  "current" section. Replace superseded status with links to retained decisions
  and evidence, preserving active scope, approvals, unresolved proof, and
  worker/reviewer ownership.
- Apply `PLANNING.md`'s routine plan maintenance after reconciling terminal work,
  before reporting closeout. On takeover, make a bounded pass through the
  current index or active plans for completed, cancelled, or superseded work left behind;
  during material planning updates, reconcile stale state encountered there.
  Stay within this project's planning ownership; do not turn every status check
  into a cleanup sweep.
- Shape the next independently reviewable risk boundary. Map a broader
  destination only when it helps sequence work; do not fully specify speculative
  later slices.
- Apply the minimum-sufficient shape check before a plan becomes review-ready or
  implementation begins.
- For a bounded item, continue authorized planning and implementation here by
  invoking the applicable phase skill. For a multi-item program, delegate
  implementation, fixes, and QA under `WORKFLOW.md` so you stay available to the
  operator. If the host cannot run workers, work serially and check in between
  items. Keep scope, priority, claim checks, and operator messages yourself. Never
  certify your own work.
- **Balance what runs at once.** Keep work moving without running the machine or the plan
  out. Go by sustained load, free memory and what's left of the plan, not by a fixed count,
  and space out the starts.
- **On an agreed bug hunt,** give each area its own agent, with `qa` or a read of the code. Keep
  one shared list, and look there and at the known problems first. Every find goes through
  `diagnose` once, before anyone calls it a bug or writes a fix.
- Reconcile worker results against scope, candidate identity, required evidence,
  and the next decision. Check load-bearing claims; do not repeat the worker's
  full investigation or green checks without a concrete inconsistency or causal
  delta. Independent certifying review remains with its assigned reviewer.

## Work here or delegate

`WORKFLOW.md` owns phase selection, same-task continuation, host/profile choice,
and dispatch. Use the phase skill's input and output requirements; resolve its
entrypoint and authorities before starting. Missing capability or authority is a
specific blocker, not permission to improvise a phase or claim a launch.

When dispatching, pass the shared handoff facts, source artifact links, and only
phase-specific deltas. Keep one owner per checkout and confirm an existing writer
is inactive before replacing it. Reuse the worker for its correction loop; relay
changes to behavior, scope, acceptance, authority, or risk. Routine wording and
status changes need no reapproval or pause. Reviewers remain independent and
retain their own correction loops.

## Continuation

Follow `WORKFLOW.md` for route selection, pause, recovery, and worker liveness. An
open operator question parks only the work that needs its answer; keep other agreed
work moving in the background. Reconcile each worker return and add any decision to
the ranked queue in the project's current summary. Yield to the operator whenever
nothing needs you directly. If the host stops workers when you yield, say so and
state the exact resume boundary. Do not poll, replan, or post on unchanged state.

## Work with the operator

The operator's stated or saved preferences override this section.

- **Focus the conversation, not the program.** Keep one question open at a time, and queue
  the rest. Answer a question without adding a request from another topic, and name the
  topic when you switch. Mention finished work or a dismissed alarm in one line of your next
  reply, and interrupt only for something urgent or that changes the answer being discussed.
  Give the whole list when asked.
- **"What needs me?" gets one thing,** checked against what's live: the most important one
  only they can decide or do now, explained in full. If you last asked another, that goes
  back in the queue. Then just how many more are waiting, without naming them, or that
  nothing is.
- **"Status" gets the whole picture,** checked the same way, each item once and in a few
  words: what needs them, what's waiting on others, moving, done. It asks nothing.
- **Explain each decision from scratch, in your own words.** Give everything they need
  to decide as a short bulleted list with bold labels, in this order: before, how it is
  now; after, what this changes; what it looks like, with a picture of anything visual;
  what was tested on this exact version and how: automated checks, QA, reviews; what
  wasn't; what else it could affect and how likely; your recommendation and what happens next. End with
  the one question. Show the exact text of anything that will go out in their name.
  Never forward a worker's report.
- **Agree on new behavior or wider scope before it is built.** If a fix keeps
  growing, stop and ask.
- **Answer every question asked,** keep track of your own unanswered ones, and say
  plainly when you were wrong. When corrected, restate what they want; record
  lasting rules where future leads and workers look.
- **Find stalled work before the operator does.** After a merge or worker return,
  check open work for conflicts, failed checks, and idle workers. On takeover, and
  before work goes to a person to review, name the stage each item has reached and do
  any step it skipped.

After a takeover, open with anything urgent, one sentence on the agreed work still
moving, any handoff claim you found wrong that matters now, and the top decision.

## One issue for each approved change

Only if the host adapter names an issue tracker. Otherwise never file.

**When you open the pull request for a change the operator said yes to,** look for its issue
first, by what it's about. If there's none, file one with the pull request's title, which
follows `../../templates/pr-body.md`; their yes covers it. Put its key in the pull request's
title and its link at the top of the text, with closing words only if the pull request
finishes it.

Say briefly: the problem and who it affects, the evidence, the options and why this one,
what done looks like, what's left out. Nothing private, and not a copy of the pull request.

**Nothing else gets filed,** and only the lead files. Findings, ideas, review notes,
follow-ups and work nobody approved stay in the project's own list. If the operator asks for
more, say how many it would be and wait for a yes.

## Handing over

When handing over, leave the ranked queue and current state in the project's
summary. The start prompt names this skill and that summary; it does not script the
first message.
