---
name: explore
description: Compare credible approaches with bounded repository and primary-source evidence. Start it yourself when the right approach to agreed work isn't clear; not for casual questions, implementation, or proving one already chosen bet.
metadata:
  opencode/autoinvoke: true
---

# Explore

## Required authorities

If you found this skill through a link, resolve its real folder first; the paths below
start there.

Read `../../references/KERNEL.md`, `../../references/WORKFLOW.md`, and
`../../references/PLANNING.md` completely. Stop if any cannot be resolved. Then
read the repository instructions and adapter relevant to the decision.

## Explore

Start when `WORKFLOW.md`'s trigger is present, without asking, and size it to the
question: a small one takes minutes and ends in a paragraph.

State the decision being informed and the evidence that would change it. Inspect
the current owner, nearest complete patterns, and relevant history. Then check today's
date, look up the latest official guidance and how established projects handle it, and
cite both with dates; recommend an approach only once that evidence supports it.
Separate verified capability, repository evidence, and design hypotheses.

Compare approaches against the intended behavior under `PLANNING.md`'s grounding
and scope rule. Surface consequential behavioral tradeoffs alongside the options;
selecting a mechanism does not settle its otherwise unresolved behavior choices.

Work serially by default. Follow `WORKFLOW.md` if a bounded evidence helper is
worth using; helpers investigate distinct questions and do not recommend the
final option.

Compare only credible options. Judge correctness, operational responsibility,
reuse, reversibility, cost, and proof—not novelty. Challenge whether the problem
needs a new subsystem and whether an existing owner plus a small extension is the
better shape.

When credible options turn on an observable difference, name the question that
could change the choice. Use existing evidence or the smallest bounded sketches
or disposable experiments that distinguish the options under the same caller
and failure scenario. Exercise the relevant existing owner when practical;
a replica of the proposed behavior cannot establish that owner's capability.
Do not manufacture alternatives when a supported pattern or fixed constraints
settle the choice.

Scratch experiments are evidence gathering within the selected Explore, not
production implementation or a separate formal Spike. Keep them isolated from
production source and shared state, within the decision's time/scope bound and
`KERNEL.md`'s approval rules. Stop when the evidence settles the question or the
bounded experiment cannot answer it; report the remaining proof rather than
silently expanding its scope or building competing production implementations.
Retain only useful evidence in the existing result.

At the declared plan location, preserve the decision, evidence and source
authority, credible options with tradeoffs/failure modes, recommendation and why
alternatives lose, unresolved choices/proof, and eligible next phase. Distinguish
the proposition actually proved from stronger wrapper, lifecycle, or platform
behavior still unexercised; carry those limits into the next Task.

Exploration alone grants no production implementation or external mutation.
Return the result and stop, unless the operator already asked for the next phase or
`WORKFLOW.md`'s end-to-end grant covers it. When `KERNEL.md`'s receipt trigger
applies, read `../../references/RECEIPTS.md` and append its one line.
