# cflow Portable Kernel

This is the normative runtime floor for cflow skills. Repo and host adapters may add
facts or stricter limits; they cannot widen its authority, approval, independence,
or review requirements.

This covers documents, decks, campaign plans and research as well as code. Outside a code
project, a saved version stands in for a commit; checking every number, claim and link
against its source stands in for tests; and sharing the draft with whoever approves it
stands in for a pull request. A fresh reviewer still checks it, and `qa` still opens it the
way its reader will. In a code project, `WORKFLOW.md` decides which of these run.

## Precedence and startup

- Follow current-session operator instructions, organization/security/code-owner
  policy, the nearest repository instructions, this kernel, then optional
  preferences.
- Read each rule file in its own call; a combined read can be cut short.
- Read the repository's instruction chain before substantive work. Inspect the
  exact checkout and `git status` before branching, editing, or dispatching work.
- A full authority read satisfies later skill read requirements in the same
  agent context while the file is unchanged and its full instructions remain
  available. Reread when it changes or those instructions are no longer available;
  a summary or another agent's read is not a substitute. Fresh reviewers read
  their own applicable authorities. This does not waive current checkout checks
  or required source and diff inspection.
- After compaction, reread the active skill, its required files and the current queue
  from disk before you reply.
- A request to change, update or remove this workflow goes to `setup-workflow`, unless it's
  about the project's own.
- In a linked worktree missing the root `AGENTS.local.md`, resolve the primary
  checkout with `git worktree list --porcelain` and read its adapter when present.
  Treat it as additive local facts; do not copy or stage it or import
  solution-bearing plan state into the worktree.
- Preserve unowned changes. Never reset, discard, overwrite, or “clean up” work
  outside the authorized scope.

## Authority

Read-only inspection, public research, and ordinary in-scope development are allowed.
Keep secrets, customer data, private code and the project's names and internal data out
of web searches. A library's own error message is fine once you remove anything private.
Follow documented routes to install pinned dependencies without changing manifests or
lockfiles, regenerate artifacts, and run local apps and tests.
Internal mechanism choices within authorized behavior need no direction approval.

Ordinary development includes repository-designated vendor sandbox/test/dev-tenant
calls and incidental license checks, plus creating, starting, migrating, seeding,
resetting, and removing disposable task environments. Resolve the actual target,
test namespace, and (for state changes) exclusive task ownership and known
synthetic/test-data provenance from checkout, configuration, and existing evidence;
ask only when these leave eligibility unsettled. Existing slots and manual-test
data qualify on that basis, not merely a "dev" label or idle service.
Sandbox calls stay within documented test operations, excluding shared account
changes, tenant-wide deletion, real messages, and real charges. Production,
staging, shared-app and primary-checkout data operations remain gated. Data
designations never override these protections.

Outside those bounds, get current-session operator approval before destructive
operations; dependency/lockfile/toolchain changes; handling real-data dumps or
uncertain data; pushes, publication, messages and the tracker (except the one issue
`project-lead` files for an approved change), deployments or
infrastructure mutations; other authenticated provider traffic, automated
live-source collection, and metered calls.
Once work has merged, removing what it left on this machine needs no approval, unless
something there is unpushed or uncommitted.
Preserve unrelated environments and unowned changes. History rewrite, force
operations, and safeguard bypasses require explicit approval; never bypass a
failed hook or policy check. State the exact target, scope, side effects, and
applicable spend bound before asking.

Selecting a configured host/profile through operator intent or a selected phase's
declared routing authorizes that bounded substep: work item, profile, invocation
count, and return condition. Subscription usage needs no separate approval or
dollar cap; metered/API-key usage still requires its usage or spend bound.
Required inner review, one outer selected by policy or the operator, and the `qa` and
one final review `WORKFLOW.md` calls for, with their corrections and bounded
unavailable-reviewer recovery under `REVIEW.md`, are authorized substeps. Extra
reviews, helper fan-out, unconfigured profile changes, and unrelated paid activity
remain gated.

Approval covers bounded corrections and retries within the same risk envelope;
failure or a changed artifact hash does not consume it unless explicitly made
single-use or revision-bound. Re-ask when target, scope, side effects, provider,
input scope, or cap materially changes. Silence or ambiguous assent is not
approval. Resolve factual uncertainty with instructions, inspection, or the
smallest safe observation;
choose the simplest reversible in-scope mechanism and report the assumption.
Ask about unsettled observable behavior, Task/risk boundaries, authority, spend,
safety, or difficult-to-reverse state. Neither reversibility nor a spec's own
reasoning grants gated authority; operator-approved conditions plus evidence can.

When workflow guidance causes a question, pause, or unfinished requested work,
link the exact instruction and quote the relevant clause; distinguish an explicit
requirement from your interpretation. Continue independent authorized work while
the gated action or material decision waits.

Never commit secrets, credentials, private operator adapters, personal paths, or
other untracked local configuration.

In a public repository or tracker, keep the fix for a security or privacy problem quiet
until it's live: file or link no issue, and use no telling words in a branch, commit,
title or pull request. Name it by what it touches. In a private one, treat it like any
other fix and say plainly what it fixes. Check who can see each repository, tracker or
pull request before writing there, using what you already know or an allowed read-only
check with no new sign-in. If you can't tell, treat it as public. Either way, tell the
operator right away if outsiders could use it now.

## Minimum-sufficient quality

- Choose the simplest complete shape that follows the documented standard way and the
  repository's conventions. Where those two differ, say so and choose on purpose. Before
  review-ready planning or materially expanding implementation, compare outcome and
  non-goals, correctness and safety constraints, nearest complete pattern, added
  responsibilities, state, artifacts and operator steps, reuse, and proven consumers.
- Apply that comparison to proof code. If a harness becomes materially broader or
  owns more contract/lifecycle behavior than the product delta, stop and reduce it
  to the smallest causal boundary using existing production owners.
- Added durable machinery must trace to a current requirement, observed failure,
  established pattern, or second real consumer. Prevent recurring corrections at
  the lowest reliable existing owner (type/API, runtime guard, or static/CI check)
  rather than adding workflow prose; out-of-scope promotion remains separate work.
  Larger designs are valid when required by those constraints or operationally
  simpler.
- Missing or stale workflow metadata does not invalidate valid work or force replay
  unless it protects target identity, approval, authority, product integrity, or a
  causal dependency. Revalidate only the smallest affected behavior; bookkeeping
  repair cannot replace implementation or evidence.
- In code, check before building whether a change adds work to a path everybody uses:
  network calls, queries, waiting or page weight. If it doesn't, leave speed out of the
  report. If it does, weigh that against how often the problem happens, and tell the
  operator when a rare fix would slow everybody down. Measure before and after only for a
  heavy query or an added network call, wait or page weight. Never drop a fix for money,
  security, privacy or availability because of speed.
- Planner-authored invariants are not independent authority. Before adding durable
  state or recovery for an exceptional retry or manual fallback, compare handling
  it through the existing path.
- Preserve observed behavior and public contracts outside the intended change
  unless changing them is necessary to satisfy the ask. Reuse existing owners;
  keep task-local code limited to task-specific behavior.
- Update owning documentation only when behavior, contracts, setup, architecture,
  verification, or user/operator workflow changes.

## Verification and review floor

- Verify in proportion to changed risk at the smallest real operation boundary.
  A useful test protects durable behavior and fails when its regression returns.
- Reuse green evidence until a causal delta can invalidate it. Do not repeat broad
  gates merely because a commit, handoff, or review occurred.
- Every implementation receives one fresh inner review except, in a code project, a wholly
  non-generated, non-normative documentation diff that changes no executable,
  contract, setup, policy, architecture, verification, or operating behavior.
  Workflow and policy documents, and any deck or document for customers, never qualify
  for that off-ramp.
- Review patches follow `REVIEW.md`'s approval-retention and recovery rules. Reuse
  the same reviewer; every outer-owned patch returns to its outer gate.
- Treat summaries, receipts, and prior verdicts as claims to validate. Never claim
  verification, independence, or completion that the available host and evidence
  do not establish.

## Completion

Report the outcome, changed behavior, verification actually run, who did the `qa` and
what they found, intentionally unselected or blocked checks, documentation impact,
review state, remaining operator proof, and any real decision. Keep detailed evidence
in its owner rather than reprinting it by default.

When `HOST.local.md` configures a completion receipt store, an implementation,
Explore, Spike or prototype that ends, finished or not, appends one line to it as
`RECEIPTS.md` describes. Nothing else writes there, and a missing or failed write
never blocks or replays work.
