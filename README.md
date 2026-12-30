# cflow

cflow takes a change from an idea to a pull request that's ready for a person to review. Your agent plans when the work needs it, has fresh agents review and test the result, and comes to you for the decisions that are yours.

It works with Claude Code, Codex and OpenCode. Claude Code is the main one.

## Set it up

On your computer, open the Claude app's **Code** tab, the Codex app or OpenCode, and send this:

> Set this up: https://github.com/ccolosimo3/cflow

It asks one question, or a few if you'd rather choose, and does the rest. It adds one folder, shortcuts to its skills and one line to your app's instructions, so it's on in every new chat. Send the same message again any time: it updates your copy and keeps your settings. Coming from v2, use the message in the [release notes](https://github.com/ccolosimo3/cflow/releases/tag/v3.0.1).

Later, just say what you want: "use high from now on", "stop the extra checks", "add Gemini as a reviewer", "update the workflow" or "remove the workflow".

*Agents: read [`workflow/skills/setup-workflow/SKILL.md`](workflow/skills/setup-workflow/SKILL.md) in this repository and follow it. On a Mac, if `xcode-select -p` fails, don't run `git`; download the files instead. Don't put a copy in the person's own folder.*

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

1. **Plan, if it needs it.** Small, clear work skips this. Otherwise your agent compares approaches, tests a risky assumption, or writes a spec, which a fresh agent reviews. "Fresh" means it hasn't seen the work before.
2. **Build it,** with tests.
3. **Code review** by a fresh agent. When there's real risk, a second one reviews it too.
4. **QA.** A fresh agent uses the finished version the way people will: a short look for a small fix, a thorough one for a risky change. If your agent can't run your project, it says so and asks whether to go on.
5. **Final review.** One last look at the whole change: does it do what was asked, and is it built the right way? For a code change it's usually **full:** seven agents each look for one kind of problem, and an eighth checks what they found. It's **focused** when one look settles it, such as one price or one label. Your agent tells you the size first. Want it lighter? Say "use the lighter final review"; bigger changes to money, access or saved data still get the full one.
6. **Draft PR.** For work you've agreed to, your agent opens it, answers any review bots and gets the checks green. Anything else it finishes stays on your computer until you've agreed to it.
7. **Human review.** Your agent asks you who should review it. Once it's merged, your agent clears away what the work left on your computer.

What a check finds gets fixed and checked again. For something tiny, one fresh agent does steps 3 to 5 together. Plain docs, and changes nobody would notice even if they went wrong, skip QA and the final review. Documents for customers don't, and steps people follow for access, money or data are checked like code. You can change the size of a review, or skip a step, by saying so.

Documents and decks work too. They get the same checks and end at a finished draft, with every number, claim and link checked against its source.

## What you can ask for

Ask in your own words, or name a skill. If you've already built something, ask your agent to take it from there.

| Skill | What it does |
|---|---|
| `project-lead` | Runs a project and brings you one decision at a time. Say "what needs me?" for the one that matters most, or "status" for the short whole picture |
| `explore` | Compares real options before you choose one |
| `diagnose` | Something looks broken? It makes it happen, finds the cause, and proposes the proper fix |
| `spike` | Tests one risky idea with throwaway code |
| `spec` | Writes down what to build and how you'll know it works |
| `implement` | Builds one piece of work and takes it through its reviews and QA |
| `qa` | Uses the product the way people do and reports what's wrong. Works on one change or a whole area |
| `final-review` | The final review of your own finished work. Picks the size, does the focused one itself, and hands a full one to `full-spectrum-review` |
| `full-spectrum-review` | The full review, whenever you want it |
| `review-pr` | Reviews someone else's pull request: give it the link. It reads the change, uses it, tries to disprove every finding, and suggests only what's worth raising. It posts nothing without your OK |

There are smaller helpers too, such as `how` and `why` for understanding code and `show-me` for pictures.

## What's new in v3

Your work goes further before it reaches you: better research, QA by a fresh agent, a full final review of your code, bugs traced to their cause, and reviews of other people's pull requests that test what they raise. The [release notes](https://github.com/ccolosimo3/cflow/releases/tag/v3.0.1) have the rest.

## Your plans and project facts

Project facts stay in the project. Plans go in a private `.agent-workflow/plans/` folder inside each repository, kept out of Git, or wherever you choose. Small work can stay in the conversation.

The [package overview](workflow/README.md) covers the structure, and the [setup steps](workflow/docs/SETUP.md) are what your agent follows.
