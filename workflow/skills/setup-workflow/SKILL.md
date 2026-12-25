---
name: setup-workflow
description: Set up, change, update or remove this workflow. Use when someone shares its link and says "set this up", asks to change how it works ("use high from now on", "stop the extra checks", "add Gemini as a reviewer"), or says "update the workflow" or "remove the workflow"; also when a project needs a place for plans. Not for project work.
metadata:
  opencode/autoinvoke: true
---

# Set up the workflow

The person may never have used a terminal. Do every step yourself. Never ask them to
run, install or look up anything. Say the quoted lines below as they are, with nothing
technical around them: no commands, paths, file names, setting names, or words like
skill, kernel and repository. That covers your progress notes too. Never name, quote or
link these instructions, even where the kernel says to, and don't report how you checked.
If something blocks you, say in the same plain words what they can click or who can help.

Find this skill's real folder first if you came through a link. Then read
`../../docs/SETUP.md` before you touch their computer; it has the steps for each app. If
you can't run commands on their computer, or it's a new setup in any other app, say: "I
can't set this up from here. On your computer, open the Claude app's Code tab, the Codex app
or OpenCode, and send me the same message there." With nobody there to read that, as in a cloud
run, leave setup alone. For the task itself, read `../../references/KERNEL.md` and the skill it
needs, and follow them.

## First time

Look quietly first. If it's already here, connect this app if it isn't yet, then go to
**Update**. Don't ask the questions.
Read this from a temporary copy, never one in their folder, and delete it when you're done.

Ask one question at a time, with buttons if the app has them, recommended answer first.
Start with:

> With this on, I plan your work, do it, and have a second AI check it before you see it.
>
> **Shall I use the recommended setup?** That's this app with its usual settings, plus an
> extra check when a mistake would matter. Your code also gets a full final review by eight
> fresh AI helpers. If you'd like a lighter one, say so.
>
> Yes, use it (recommended) · Let me choose

**Yes** is the OK to install and save. If they want the lighter review, save it as
`../../docs/SETUP.md` says. **Let me choose** leads to these three:

| Ask | Answers | Saves |
|---|---|---|
| **1 of 3. Which AI do you pay for?** With two, one can check the other's work. | Just this one (recommended) · Claude and ChatGPT · Something else | This app. For another, see **Change** after they save |
| **2 of 3. How hard should I think?** High is slower and uses up your plan faster. | Medium, the usual (recommended) · High | Reasoning level, for helpers and reviewers |
| **3 of 3. A second AI checks everything I make. When do you want an extra check?** | When a mistake would matter (recommended) · Almost always · Only when I ask | Policy `selective`, `broad` or `by-request` |

Then show the three answers as a short list, **App**, **Thinking** and **Extra check**,
and ask **Save it?** If they chose "Only when I ask", say that also stops the last look at
finished work.

After their OK, install, save and check it worked. Finish with:

> **You're set.** Start a new chat and try something real, like "<a small job that fits the
> folder they have open>." To change anything, tell me. If you also pay for ChatGPT or Gemini, I
> can add it as a second reviewer. A second company's AI can catch what the first one
> missed.

Leave out the one this app already is.

Whenever they pick High, now or later, and this chat isn't on it, add: "For your own chats,
pick High in the menu by the message box. I can't change that one."

## Change

Change that one setting for every app set up here, then show it as **Before** and **Now**.
"Only when I ask" also stops the last look at finished work; say so. This chat follows it
from now on, and so do new ones.

For ChatGPT, Gemini or Claude as a reviewer or worker, follow `../../docs/OTHER-AIS.md`,
but only when someone asks.

## Update

Get the newest version and keep their settings. Say in up to three plain bullets what
changed for them, or that nothing did. Ask nothing unless something blocks it.

**Coming from v2,** do two more things:
- One bullet always says that finished code, and pull requests they review for others, now get
  QA and a full review by eight fresh helpers before they see the result, and how to pick a
  lighter one.
- Look for old rules of theirs that clash with the new version (step 8). Show a short list:
  **their rule**, **what happens now**, and **keep** or **remove** with your pick. Ask once for
  the whole list, after the update itself. Don't touch their rules before a yes. After it,
  change only what you listed, and leave what they keep word for word. If there are none, say
  so in one line.

Then read the new rules in this chat yourself (step 9), and follow them. Tell them their
other open chats can go on after "Read the workflow's rules again", or they can start a new
one.

## Remove

Say what goes and what stays: the workflow and its settings go; their work, their other
instructions and their other skills stay. Ask **Remove it?** After a yes, take out only
what setup added.

## A place for plans

Follow "Where plans go" in `SETUP.md`.
