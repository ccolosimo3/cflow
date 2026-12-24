# cflow

cflow takes work from an idea to something a person can review: a pull request, a document, a deck or a plan. Your agent plans when the work needs it, has other agents check the result, and comes to you for the decisions that are yours.

It works with Claude Code, Codex and OpenCode. Claude Code is the main one.

## Set it up

On your computer, open the Claude app's **Code** tab, the Codex app or OpenCode, and send this:

> Set this up: https://github.com/ccolosimo3/cflow

It asks one question, or a few if you'd rather choose, and does the rest. It adds one folder, shortcuts to its skills and one line to your app's instructions, so it's on in every new chat. Send the same message again any time: it updates your copy and keeps your settings.

Later, just say what you want: "use high from now on", "stop the extra checks", "add Gemini as a reviewer", "update the workflow" or "remove the workflow".

*Agents: read [`workflow/skills/setup-workflow/SKILL.md`](workflow/skills/setup-workflow/SKILL.md) in this repository and follow it. On a Mac, if `xcode-select -p` fails, don't run `git`; download the files instead. Don't put a copy in the person's own folder.*

https://github.com/user-attachments/assets/17d30f20-1bba-4534-b3e8-072a9b27b7de

## What happens to your work

Code, documents, decks and campaign plans all take this path. Outside a code project, every number, claim and link is checked against its source, and you get a draft to share instead of a pull request.

```mermaid
flowchart TD
    A["Your idea"] --> B{"Small and<br/>clear?"}
    B -->|"Yes"| I["Build"]
    B -->|"No"| P["Plan"]
    P --> I
    I --> R["Review"]
    R --> Q["QA"]
    Q --> F["Final review"]
    F --> D["Draft"]
    D --> H["A person<br/>reviews it"]
    R -.->|"Docs in a<br/>code project"| D
```

1. **Plan, if it needs it.** Small, clear work skips this. Otherwise your agent compares approaches, tests a risky assumption, or writes a spec, and a fresh agent, one that hasn't seen the work, reviews the spec.
2. **Build it.** Code comes with tests.
3. **Review.** A fresh agent that didn't do the work reviews it. When there's real risk, a second one does too.
4. **QA.** A fresh agent that didn't build it uses the finished version the way people will. A small fix gets a short look, and a risky change gets a thorough one.
5. **Final review.** One last look at the whole change. It's **full**, with eight agents, when a mistake could cost people money, data or access, or the change is too big for one reader. Otherwise it's **focused,** usually with one. Your agent picks the size and tells you first, because a full one is slower and uses more of your subscription.
6. **Draft.** In a code project, your agent opens a draft pull request once you say yes, answers any review bots and gets the checks green. Elsewhere, it hands you the draft.
7. **A person reviews it.** Your agent asks you who.

What a check finds goes back to be fixed and checked again. Docs and wording in a code project, and changes nobody would notice, skip QA and the final review. A document or deck for customers never does. A plain docs fix can skip the review too. You can change the size of the final review, or skip a step, by saying so. If you've already built something, ask your agent to take it from there.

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

- **One-message setup.** Send your agent the link. It asks one question, and an update asks none.
- **Clearer decisions.** Your agent brings one at a time, laid out the same way: before, after, what was tested, what wasn't, the risk and what it recommends.
- **Right-sized final reviews.** Full when a mistake would be costly, focused for the rest.
- **Built-in QA.** A fresh agent that didn't build it tries it before the final review.

## Your plans and project facts

Project facts stay in the project. Plans go in a private `.agent-workflow/plans/` folder inside each repository by default, kept out of Git, or anywhere else you choose. Small work can stay in the conversation.

The [package overview](workflow/README.md) covers the structure, and the [setup steps](workflow/docs/SETUP.md) are what your agent follows.
