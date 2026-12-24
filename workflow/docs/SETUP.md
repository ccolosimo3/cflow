# Setup steps, for agents

`setup-workflow` holds the conversation. This page is what you do on the computer. People
don't need it.

One copy of the repository lives in `~/.agents`, with the package in `~/.agents/workflow`,
and each app links to it. Never copy skill folders. Keep everything the person already has.
Don't loosen an app's permissions, log in for them, or install another app.

## Install

Look first: which app you're in, where any of our skill links lead, and which of `claude`,
`codex`, `cursor-agent` and `opencode` are installed. If a copy is here, don't install
another. If this app isn't connected to it yet, add only its links and its entry under
Hosts, plus the kernel line if their mode is always-on. Leave their reviewer list alone, and
say this app can check work too if they'd like. Then go to **Update**.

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
| Cursor | `~/.agents/skills` | Put `templates/cursor-kernel-rule.mdc` in `~/.cursor/rules`, with the full path filled in |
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
is there, and the settings match the answers. This needs no model call. Only a new chat loads it.

## Update

1. Find the copy by following a skill link. If it has no `.git` of its own, never run git in
   it: do **Without git** below, then steps 4 to 6.
2. Before fetching, look for work of theirs: tracked files changed by hand, or commits shown
   by `git log HEAD --not --remotes --tags`. If there's any, stop and tell them. Other files
   they keep there are fine.
3. `git fetch --prune`, then `git merge --ff-only` on the branch they're on. If they're on
   none, that branch is gone, or `main` already has everything in it, switch to `main` and
   fast-forward that.
4. Add links for new skills, and remove links into the copy that no longer resolve.
5. In Claude Code's `skillOverrides`, remove any entry for `setup-workflow`, so plain words
   can reach it, and change the four internal skills from `user-invocable-only` or `off`
   to `name-only`.
6. Keep every setting as it is, on-demand included. Older policy names still work.

**Without git:** download `main` again to a temporary folder and copy their `HOST.local.md`
into it. Move the old `workflow` folder aside, move the new one in, and delete the old one
last. If the old one holds other files of theirs, stop and tell them.

**Back to v2:** steps 1 and 2, then `git switch --detach v2.0.0`, or without git, the same
swap with `archive/refs/tags/v2.0.0.tar.gz`. Then remove links that no longer resolve.
Settings stay.

## Remove

Take out only what setup added: links that lead into the copy, the kernel line, link, rule
or entry, and any `skillOverrides` for our skills. Then the copy itself: its `workflow`
folder with the settings, and the repository's own `.git`, `.gitignore` and `README.md`. If
it has local commits or changes, ask first. Never delete `~/.agents` or `~/.agents/skills`;
other skills live there.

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

## Internal skills

`review-change`, `review-spec`, `independent-review` and `independent-spec-review` are
called by other steps, by name. Never turn them off or set `disable-model-invocation`: the
review that needs them would fail.

## Where plans go

Decide this only when a project needs durable plans, or someone asks. Reuse a location the
project already declares. Otherwise suggest a private `.agent-workflow/plans/` inside it,
kept out of Git through `.git/info/exclude`; a tracked folder, another place or none is fine
too. Show what you'll create, get an OK, then record it in the project's instructions
(`../templates/repo-adapter.md`), or in its untracked local file if it's private. Start with only `active/`, and one
`active/<short-name>/README.md` for each piece of work.

## App notes

- **Running without a window:** `claude -p --output-format json`, `codex exec --json`,
  `cursor-agent --print --output-format json`, `opencode run --format json`.
- **Cursor:** its `cursor agent` wrapper may install a tool, so look for `cursor-agent`.
- **Docs:** [Claude Code](https://code.claude.com/docs/en/memory),
  [Codex](https://learn.chatgpt.com/docs/agent-configuration/agents-md),
  [Cursor](https://cursor.com/docs/skills), [OpenCode](https://opencode.ai/docs/rules)
