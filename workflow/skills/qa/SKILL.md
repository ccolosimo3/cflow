---
name: qa
description: Use the running product the way its people do, look closely, and report what's wrong. Use on a change before its final review, or alone on an app, page or flow, including overnight. Not for running the test suite, reviewing code, or fixing what it finds.
metadata:
  opencode/autoinvoke: true
---

# QA

Tests show the code does what its author expected. QA shows what a person gets.

Read `../../references/KERNEL.md` and the repository's setup and device guides.
Use a fresh agent that didn't build the change, the exact version you'll name, a
disposable environment this task owns, and test data. If no fresh agent can do it, or
nothing here can run it, say so once and let the operator decide.

- **Match it to the change.** Small and local: what changed and the likeliest ways it
  could go wrong, then stop. Risky: the whole path people take, with its failures. Skip
  what the change can't affect and what the tests already prove.
- **Think about who uses it, and try what they'd do.** The main path, then the ways
  it would let them down, such as other screens and text sizes, too much or nothing in
  it, going back, losing the connection, or doing it twice.
- **With nothing to look at, run the real thing.** Run the job or service on
  realistic data. Stop it partway, run it again, and feed it the failure it's meant
  to survive.
- **Follow the money and the records.** What was shown, charged, saved and sent
  should agree.
- **Look at every picture you take.** Compare it with the screens around it, and
  with the version before when that's cheap. Repeat anything that looks wrong once.
- **Change nothing in the product.** Put back what you changed and stop what you
  started.

**Report** what's wrong, worst first: what a person sees, the steps, a picture, how
likely it is, and whether this change caused it. Then what worked, on which version
and devices. Then what you couldn't try. That last part never counts as a pass.

On a change, the author fixes and the same agent retries what the fix affects.
Alone, take the area and stopping point from the request, read the list of known
problems first, and stop at the report.
