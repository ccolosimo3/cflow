# cflow

cflow takes coding work from an idea to a pull request that's ready for a person to review. Your agent plans when the work needs it, has other agents check the result, and comes to you for the decisions that are yours.

It works with Claude Code, Codex, Cursor and OpenCode.

https://github.com/user-attachments/assets/17d30f20-1bba-4534-b3e8-072a9b27b7de

## What happens to your change

```mermaid
flowchart TD
    A["Your idea or bug"] --> B{"Small and clear?"}
    B -->|"Yes"| I["Build it"]
    B -->|"No"| P["Plan it first:<br/>explore, spike or spec"]
    P --> I
    I --> R["Code review"]
    R --> Q["QA"]
    Q --> F["Final review"]
    F --> D["Draft pull request"]
    D --> H["A person you pick<br/>reviews it"]
    R -.->|"Docs and wording only"| D
```

1. **Plan, if it needs it.** Small, clear work skips this. Otherwise your agent compares approaches, tests a risky assumption, or writes a spec, and a fresh agent, one that hasn't seen the work, reviews the spec.
2. **Build it,** with tests.
3. **Code review.** A fresh agent that didn't write the code reviews it. When there's real risk, a second one does too.
4. **QA.** A fresh agent that didn't build it uses the finished version the way people will. A small fix gets a short look, and a risky change gets a thorough one.
5. **Final review.** One last look at the whole change. It's **full**, with eight agents, when a mistake could cost people money, data or access, or the change is too big for one reader. Otherwise it's **focused,** usually with one. Your agent picks the size and tells you first, because a full one is slower and uses more of your subscription.
6. **Draft pull request.** Your agent opens it once you say yes, answers any review bots and gets the checks green.
7. **A person reviews it.** Your agent asks you who.

What a check finds goes back to be fixed and checked again. Docs and wording skip QA and the final review, and a plain docs fix can skip the code review too. You can change the size of the final review, or skip a step, by saying so. If you've already built something, ask your agent to take it from there.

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

- **Clearer decisions.** Your agent brings one at a time, laid out the same way: before, after, what was tested, what wasn't, the risk and what it recommends.
- **Right-sized final reviews.** Full when a mistake would be costly, focused for the rest.
- **Built-in QA.** A fresh agent that didn't build it tries it before the final review.

## Try it

1. Download it to a folder you'll keep:

   ```sh
   git clone https://github.com/ccolosimo3/cflow ~/.agents
   ```

   If you already have a `~/.agents` folder, pick another place, and use its path in the
   commands below.
2. Tell your agent: "Read `~/.agents/workflow/skills/setup-workflow/SKILL.md` and set this up for me." It shows you every change before making any.
3. Choose **on-demand** to use it only when you ask, or **always-on** to load its core rules in every session. You can switch later.
4. Open a new session and ask for something.

**Updating from v2:** run `git -C ~/.agents switch main`, then `git -C ~/.agents pull`. Then ask your agent to run `setup-workflow` again so it adds the new `qa` skill. Your settings stay as they are.

**Going back to v2:** run `git -C ~/.agents switch --detach v2.0.0`, then ask your agent to remove the `qa` skill, which v2 doesn't have.

**Removing it:** ask your agent to uninstall it with `setup-workflow`.

The [setup guide](workflow/docs/SETUP.md) has the details for each app.

## Your plans and project facts

Project facts stay in the project. Plans go in a private `.agent-workflow/plans/` folder inside each repository by default, kept out of Git, or anywhere else you choose. Small work can stay in the conversation.
