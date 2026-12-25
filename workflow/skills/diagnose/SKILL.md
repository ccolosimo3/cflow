---
name: diagnose
description: Find out why something is broken, and the proper fix. Use when someone reports that something looks broken, wrong or flaky, or asks what's causing a problem. Ends with the cause and a proposed fix; building it is `implement`. Not for explaining code that works; that's `why` or `how`.
metadata:
  opencode/autoinvoke: true
---

# Diagnose

End with the cause and a proposed fix. Go on to `../implement/SKILL.md` only if a fix was
asked for or agreed.

If you found this skill through a link, resolve its real folder first; the paths below
start there. Read `../../references/KERNEL.md`.

1. **Is it known?** Check the known problems and open pull requests, and build on what's
   there.
2. **Make it happen** before you name a cause, in conditions like the person's: version,
   data, device and speed. Count how often, just enough to be sure. If it won't, say why,
   use the closest safe stand-in, and name the check that's left. Don't fix a guess.
3. **Find the cause,** not the place it shows: when it came in, why it was written that way,
   and what else has it. If it works as someone decided, show the decision; you're done,
   unless a change was asked for.
4. **Score it** on `../full-spectrum-review/risk-grid.md`, for the people who meet it.
5. **Find the proper fix,** looked up as **Approach** in `../../references/REVIEW.md` says.
   Compare the simplest real options, and prefer removing the cause to adding a guard. If
   that's much bigger than the fault, show the options and wait for a choice. Say how to repair what's
   already saved wrong.
6. **Try your pick** in a throwaway copy: a test that fails first, then the same steps
   again, then what it could break nearby.

**Report in about ten lines:** what a person sees and how often, the cause and when it came
in, the score, the options and your pick with its source, the proof, and what's unchecked.
