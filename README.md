# cflow

cflow takes a change from an idea to a pull request that's ready for a person to review. Your agent plans when the work needs it, has fresh agents review and test the result, and comes to you for the decisions that are yours.

It works with Claude Code, Codex and OpenCode. Claude Code is the main one.

## Set it up

On your computer, open the Claude app's **Code** tab, the Codex app or OpenCode, and send this:

> Set this up: https://github.com/ccolosimo3/cflow

It asks one question, or a few if you'd rather choose, and does the rest. It adds one folder, shortcuts to its skills and one line to your app's instructions, so it's on in every new chat. Send the same message again any time: it updates your copy and keeps your settings.

Later, just say what you want: "use high from now on", "stop the extra checks", "add Gemini as a reviewer", "update the workflow" or "remove the workflow".

*Agents: read [`workflow/skills/setup-workflow/SKILL.md`](workflow/skills/setup-workflow/SKILL.md) in this repository and follow it. On a Mac, if `xcode-select -p` fails, don't run `git`; download the files instead. Don't put a copy in the person's own folder.*

https://github.com/user-attachments/assets/17d30f20-1bba-4534-b3e8-072a9b27b7de

## What happens to your change

```mermaid
flowchart TD
    A["Your idea"] --> B{"Small and<br/>clear?"}
    B -->|"Yes"| I["Build"]
    B -->|"No"| P["Plan"]
    P --> I
    I --> R["Code review"]
    R --> Q["QA"]
    Q --> F["Final review"]
    F --> D["Draft PR"]
    D --> H["Human review"]
    R -.->|"Docs only"| D
```

1. **Plan, if it needs it.** Small, clear work skips this. Otherwise your agent compares approaches, tests a risky assumption, or writes a spec. A fresh agent, one that hasn't seen the work, reviews the spec, including whether there's a simpler way to do it.
2. **Build it,** with tests.
3. **Code review.** A fresh agent that didn't write the code reviews it. When there's real risk, a second one does too.
4. **QA.** A fresh agent that didn't build it uses the finished version the way people will. A small fix gets a short look, and a risky change gets a thorough one.
5. **Final review.** One last look at the whole change: does it do what was asked, and is it built the right way? It's **full** when a mistake could cost people money, data or access, or the change is too big for one reader. Otherwise it's **focused.** Your agent picks the size and tells you first, because a full one is slower and uses more of your subscription.
6. **Draft PR.** Your agent opens it once you say yes, answers any review bots and gets the checks green.
7. **Human review.** Your agent asks you who should review it.

What a check finds goes back to be fixed and checked again. In a code project, docs, wording and changes nobody would notice skip QA and the final review, and a plain docs fix can skip the code review too. You can change the size of the final review, or skip a step, by saying so. If you've already built something, ask your agent to take it from there.

It works for documents and decks too. They get the same reviews and QA, and end at a finished draft, with every number, claim and link checked against its source.

## What you can ask for

Ask in your own words, or name a skill.

| Skill | What it does |
|---|---|
| `project-lead` | Runs a project: keeps the plan current, hands out work and brings you one decision at a time. Say "what needs me?" for the one thing that matters most, or "status" for the short whole picture |
| `explore` | Compares real options before you choose one |
| `spike` | Tests one risky idea with throwaway code |
| `spec` | Writes down what to build and how you'll know it works |
| `implement` | Builds one piece of work and takes it through its reviews and QA |
| `qa` | Uses the product the way people do and reports what's wrong. Works on one change or a whole area |
| `review-delivery` | The focused final review |
| `full-spectrum-review` | The full final review: seven agents each look for one kind of bug, and an eighth checks what they found |
| `review-pr` | Reviews someone else's pull request: give it the link. It runs a full review when the risk calls for it, and posts nothing without your OK |

There are smaller helpers too, such as `how` and `why` for understanding code and `show-me` for pictures. The [package overview](workflow/README.md) lists them all.

## What's new in v3

**Reviews**
- **Code changes get a final review by default.** Before, it ran only when you asked. There are two sizes:
  - **Full:** seven agents each hunt for one kind of problem: data and concurrency, contracts, security, inputs and arithmetic, failures and scale, missed intent, and shape. An eighth then confirms or rejects what they found.
  - **Focused:** usually one agent checks the finished change against what you asked for.
- **Is it built the right way?** Every final review now judges the shape of the change too: is there a simpler way, does it reuse what's already there, and does it follow how the repository works? Before, plans got that question, and code review only challenged additions that weren't needed.
- **Better reviews of other people's PRs.** `review-pr` picks its size from the risk, up to the full review, and asks the same questions about shape on every one.
- **Built-in QA.** A fresh agent uses the finished change before the final review.

**Planning and building**
- **Current best practice first.** `explore` checks the latest docs and how established projects do it, and cites them, before it recommends anything.
- **Fewer flaky tests.** A test that depends on timing, dates or order has to prove itself before it reaches CI.

**Working with you**
- **One decision at a time,** always laid out the same way: before, after, what was tested, what wasn't, the risk and a recommendation.
- **"What needs me?"** gets the one thing that matters most. **"Status"** gets the short whole picture.
- **One-message setup,** and Gemini or ChatGPT as an extra reviewer if you ask for it.

## Your plans and project facts

Project facts stay in the project. Plans go in a private `.agent-workflow/plans/` folder inside each repository by default, kept out of Git, or anywhere else you choose. Small work can stay in the conversation.

The [package overview](workflow/README.md) covers the structure, and the [setup steps](workflow/docs/SETUP.md) are what your agent follows.
