# Setup steps, for agents

`setup-workflow` holds the conversation. This page is what you do on the computer.

One copy of the repository lives in `~/.agents`, with the package in `~/.agents/workflow`,
and each app links to it. Never copy skill folders. Keep everything the person already has.
During setup, don't loosen an app's permissions, log in for them, or install another app.

## Install

Look first: which app you're in, where any of our skill links lead, and which of `claude`,
`codex` and `opencode` are installed. If a copy is here, don't install another. If this app
isn't connected to it yet, add only its links and its entry under Hosts, plus the kernel
line if their mode is always-on. Leave their reviewer list alone. Then go to **Update**.

After their OK, run this in one go, with only the apps they chose in the last loop. Keep
the `sh` wrapper: without it, some apps carry on after an error and overwrite files.

```sh
sh <<'EOF'
set -eu
R=https://github.com/ccolosimo3/cflow; A="$HOME/.agents"; T=$(mktemp -d)
if command -v git >/dev/null && { [ "$(uname)" != Darwin ] || xcode-select -p >/dev/null 2>&1; }; then
  git clone -q "$R" "$T/new"
else
  mkdir "$T/new"; curl -fsSL -o "$T/new.tgz" "$R/archive/refs/heads/main.tar.gz"
  tar -xzf "$T/new.tgz" -C "$T/new" --strip-components=1
fi
ls -A "$T/new" | while read -r f; do
  if [ -e "$A/$f" ] || [ -L "$A/$f" ]; then echo "already there: $A/$f"; exit 1; fi
done
mkdir -p "$A"; cp -R "$T/new/." "$A/"; rm -rf "$T"
for app in claude codex; do
  case $app in claude) d="$HOME/.claude/skills" ;; *) d="$HOME/.agents/skills" ;; esac
  mkdir -p "$d"
  for s in "$A"/workflow/skills/*/; do
    n=$(basename "$s"); [ -e "$d/$n" ] || [ -L "$d/$n" ] || ln -s "${s%/}" "$d/$n"
  done
  echo "$app: $(find "$d/" -type l | wc -l) links"
done
EOF
```

- **"Already there":** this run installed nothing. If it's our own copy, from a run that just
  failed, fix the cause and finish the copy and links. Otherwise set
  `A="$HOME/.agent-workflow"`, run it again, and use that path below.
- **No git:** it downloads a file instead. Never ask someone to install git. On a Mac
  without developer tools, even `git --version` opens an install window.
- **A different skill already has one of our names:** theirs stays. Tell them.
- **Windows:** use the environment the app runs in. On native Windows and Git Bash, make
  directory junctions (`mklink /J`), because `ln -s` there copies the folder and breaks it.

Then load the kernel in every chat, and write the settings.

| App | Skills folder | Loading `references/KERNEL.md` |
|---|---|---|
| Claude Code | `~/.claude/skills` | Add the line `@~/.agents/workflow/references/KERNEL.md` to `~/.claude/CLAUDE.md` |
| Codex | `~/.agents/skills` | Add this line to `AGENTS.md` in `$CODEX_HOME` or `~/.codex`, with the full path: "Before anything else in a new chat, read `<path>/references/KERNEL.md` completely and follow it." Use `AGENTS.override.md` only if it already has text, because it hides `AGENTS.md`. Don't link either file: the app's own settings can write to it |
| OpenCode | `~/.agents/skills` | Add the kernel's full path to `instructions` in its global config; `opencode debug paths` finds it |

**Settings** go in `workflow/HOST.local.md`, which Git ignores. Use the model this app is
running, by its exact name. `../templates/host-adapter.md` lists every field for people
who want more.

```text
- Package: <full path>
- Activation mode: always-on
- Completion receipt store: disabled

## Hosts
### claude-code
- Profile `default`: model <exact name>; reasoning medium
- Native isolated agent: <how this app starts a helper that hasn't seen the chat>. Always
  set its <name of the option for thinking level> to this profile's reasoning.

## Workload preferences
- Implementation: the current app's `default`
- Inner review: the current app's `default`, in a fresh context

## Outer gates
- Policy: selective
- Reviewer choice: ordered
- Ordered outer-review profiles: <every app set up here, as `<app>/default`>
- Same-host fresh-context fallback: allowed
```

**Check it:** each chosen app has a link for every skill, they all resolve, the kernel line
is there, and the settings match the answers. A new chat loads it by itself.

## Update

1. If the app loads it as a plugin, update that where they added it, then do steps 5 to 9.
   Otherwise find the copy, the folder that holds `workflow/`, by following a skill link or, in
   OpenCode, a path in its `skills.paths` setting. If it has no `.git` of its own, never run git
   in it: do **Without git** below, then steps 4 to 9.
2. Before fetching, look for tracked files changed by hand, or commits of theirs, shown by
   `git log HEAD --not --remotes --tags`. If there are any, stop and tell them. Other files
   are fine.
3. `git fetch --prune`, then `git merge --ff-only` on the branch they're on. If they're on
   none, that branch is gone, or `main` already has everything in it, switch to `main` and
   fast-forward that.
4. Add links for new skills, and remove links into the copy that no longer resolve or whose
   folder has no `SKILL.md`. If they already have a skill of their own with one of our names,
   theirs stays: add no link, move no override to it, and tell them. Read ours by its path
   wherever a step names it, and write that in `HOST.local.md` with the path, so later chats do
   too.
5. In Claude Code's `skillOverrides`, remove any entry for `setup-workflow`, so plain words
   can reach it. Move an entry for an old name to the new one, with their choice: `review-delivery`
   is now `final-review`, `review-change` is `inner-review`, `review-spec` is
   `inner-spec-review`, `independent-review` is `outer-review`, and `independent-spec-review`
   is `outer-spec-review`. Then change any of the four internal skills set to
   `user-invocable-only` or `off` to `name-only`. If `final-review` ends up on either, finished
   work can't start it, so put that in step 8's list and ask.
6. Keep every setting, on-demand included. Rename any outer-review policy called
   `risk-selected` to `selective`, and `operator-invoked` or `disabled` to `by-request`.
7. If v2 set up Cursor, leave it and say it's no longer supported.
8. **Coming from v2,** read their own rules: `HOST.local.md`, each app's global `CLAUDE.md` or
   `AGENTS.md`, the open project's rule files, and the rules in their private plans folder, if
   they have one. List only what contradicts the new version or was replaced by it, such as a
   full review only on request, questions saved up, the repository's own way as the only
   standard, or work that ends at code review. You can't tell an old rule from a deliberate one,
   so ask. **Recommend removing** a rule that only repeats how v2 worked or turns off what this
   version does by default, such as those four, and say in a line what they'd get back. A direct
   order such as "never" or "only when I ask" isn't a reason: **recommend keeping** a rule only
   when they wrote why, or when it's plainly their own choice, such as asking before every
   commit or a model, and say in a line what keeping it gives up. Saved settings, `by-request`
   included, aren't on this list. Where a private file uses an old skill name from step 5, offer
   the new one. If the project shares a file through Git, report the clash and never edit it.
9. **An open chat** keeps the old rules until it reads `references/KERNEL.md` and the
   `SKILL.md` it's using again, in full, from disk, under its new name if it has one. Then it
   says that these replace the ones it read before, and carries on; a running project lead does
   the same. If a new skill such as `qa` isn't in its list yet, it reads that skill's file by
   its path.

**Without git:** download `main` again to a temporary folder and copy their `HOST.local.md`
into it. Move the old `workflow` folder aside, move the new one in, and delete the old one
last. If the old one holds other files of theirs, stop and tell them.

## Remove

Take out only what setup added: links that lead into the copy, the kernel line, link, rule
or entry, any `skillOverrides` for our skills, and the `~/.zshenv` line if you added it.
Then the copy itself: its `workflow` folder with the settings, and the repository's own
`.git`, `.gitignore` and `README.md`. If it has local commits or changes, ask first. Never
delete `~/.agents` or `~/.agents/skills`; other skills live there. Any AI tool you added
stays; say so.

## Always-on or on-demand

Always-on loads the kernel in every chat. On-demand keeps only the skills, for someone who
asks for that. Switching adds or removes the kernel line, and nothing else.

## Second reviews

| `Policy` | A second reviewer runs |
|---|---|
| `broad` | On most work, except small, clear changes |
| `selective` (default) | When there's real risk, or on request |
| `by-request` | Only on request. The final review waits for one too |

`WORKFLOW.md` owns the rest, including timing and who reviews.

## The usual final review

Full, unless someone asks for a lighter one. Before you save
`Usual final review: focused`, say: "The lighter review usually uses one AI reviewer
instead of eight. It uses much less of your plan, and it can miss problems the full one
finds. It covers your own work and the pull requests you review for others. Bigger changes to
money, access or saved data still get the full one." If they want the two apart, save
`Usual review of others' pull requests` as well.

## Internal skills

`inner-review`, `inner-spec-review`, `outer-review` and `outer-spec-review` are
called by other steps, by name. Never turn them off or set `disable-model-invocation`: the
review that needs them would fail.

## Where plans go

Decide this only when a project needs durable plans, or someone asks. Reuse a location the
project already declares. Otherwise suggest a private `.agent-workflow/plans/` inside it,
kept out of Git through `.git/info/exclude`; a tracked folder, another place or none is fine
too. Show what you'll create, get an OK, then record it in the project's instructions
(`../templates/repo-adapter.md`), or in its untracked local file if it's private. Start with only `active/`, and one
`active/<short-name>/README.md` for each piece of work.

## When searches fail on a Mac

If an agent's searches stop with "no matches found", zsh refused a pattern without quotes,
such as `--include=*.ts`, and the search never ran. Offer to add this line to `~/.zshenv`,
and add it only after a yes:

```sh
[[ -n ${ZSH_EXECUTION_STRING-} && ! -o interactive ]] && setopt no_nomatch
```

It changes only commands that agents and other programs send with `zsh -c`. The person's
own Terminal windows and script files stay as they are.

## App notes

- **OpenCode without a window:** `opencode run --format json`.
- **Docs:** [Claude Code](https://code.claude.com/docs/en/memory),
  [Codex](https://learn.chatgpt.com/docs/agent-configuration/agents-md),
  [OpenCode](https://opencode.ai/docs/rules)
