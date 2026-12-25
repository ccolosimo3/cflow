# Adding another company's AI, for agents

Read this only when someone asks for one, as in "add Gemini as a reviewer" or "use ChatGPT
as a worker". Nobody needs it: with one app, a fresh agent of that app does every review.

Each maker has a command, and that's how a lead starts an agent from another company's
model, such as an outer reviewer: `codex` for ChatGPT, `agy` (Google's Antigravity) for
Gemini, and `claude` for Claude, when the lead is in Codex or OpenCode. Antigravity reviews
or builds. It never leads: the project lead stays in Claude Code, Codex or OpenCode. The full
review's script calls Gemini `neon`, after its model, as in `neon:<model>:<effort>`.

## Add one

Run `bash <this package>/skills/setup-workflow/scripts/add-ai.sh check <codex | agy | claude>`.
It changes nothing. Go by its last line. Speak plainly, as `setup-workflow` says.

- **`ready`:** save it, then say the "ready" line below.
- **`needs-install`:** say this, with the maker's own name and address, and wait for a yes:

  > To have ChatGPT check work, I need to install a tool from OpenAI, from chatgpt.com. It
  > goes in your own folder, and may add a line to a startup file so your computer can find
  > it. Then your browser opens for you to sign in. I never see your password.
  >
  > It uses your ChatGPT plan. If your account pays by use, that applies here too. OpenAI's AI
  > will read the work it checks.
  >
  > **Install it?** Yes · Not now

  For Gemini, it's Google, from antigravity.google, on your Google account's plan. For
  Claude, it's Anthropic, from claude.ai, on your Claude plan. For a worker, say "will read
  and change files in this project". After a yes, run it with `add`.
- **`needs-sign-in`:** the same, but start with "To have ChatGPT check work, your browser will
  open for you to sign in to OpenAI. I never see your password." and end with "**Go ahead?**"
- **Anything else:** say the matching line below, save nothing, and carry on.

`add` takes up to 15 minutes, so run it in the background if your tool stops sooner. First
say: "Installing now. When your browser opens, sign in there."

| Last line | Say |
|---|---|
| `ready` | "**ChatGPT is ready.** It will read and check work when a mistake would matter, on your ChatGPT plan. To stop, just tell me." If it printed `changed a startup file`, add: "I also added one line to a startup file, so your computer can find it." |
| `install-failed` | "ChatGPT's tool didn't install, so I left it out. Everything else works as before." |
| `sign-in-failed` | "The sign-in didn't finish, so I left ChatGPT out. Say 'add ChatGPT' to try again." |
| `no-browser` | "There's no browser here to sign in with, so I left ChatGPT out." |
| `pays-per-use` | "ChatGPT is set up here to charge per use, not through your plan, so I left it out." |
| `as-root` | "I can't install it safely from this account, so I left ChatGPT out." |

Never ask for, type, read or show a password, code, key or sign-in file, and never switch to
an API key. Install only through this script or, on Windows, the commands below. An update
never installs or signs in again.

**Save it** in `HOST.local.md` only after `ready`: under Hosts, its name, the path and version
the script printed, a profile, and its command from the next section. For a reviewer, put it
first in the outer-review profiles; for a worker, under Implementation. When someone wants it
for one piece of work, save nothing.

**To stop,** take it out of the settings, and say the tool itself stays installed and signed
in.

**Windows:** the script needs a Unix shell. In PowerShell, not as administrator, follow the
same steps and words, with these, and repeat nothing they print. Save it only when the last
command shows a plan sign-in.

| | Install | Sign in | Check |
|---|---|---|---|
| ChatGPT | `irm https://chatgpt.com/codex/install.ps1 \| iex` | `codex login` | `codex login status` |
| Gemini | `irm https://antigravity.google/cli/install.ps1 \| iex` | `agy login` | `agy login --status` |
| Claude | `irm https://claude.ai/install.ps1 \| iex` | `claude auth login --claudeai` | `claude auth status` |

## Start an agent

First run the script's `check` in the same shell. Unless it says `ready`, don't start one: a
key set since then would charge them per use. On Windows, use the Check command above, and
don't start one if a paid key is set, such as `CODEX_API_KEY`.

Run it in the project's folder. Each run starts fresh, so the prompt gives the full path of
every file to read, `KERNEL.md` and `REVIEW.md` included. Save a code change to a file and
give its path too, because `claude` can't run Git here. These are read-only, for reviews:

```sh
codex exec --json --skip-git-repo-check --ignore-user-config --ignore-rules \
  -c sandbox_mode='"read-only"' -m <model> -c model_reasoning_effort='"high"' "$PROMPT" < /dev/null

claude -p "$PROMPT" --output-format json --model <model> --effort high --strict-mcp-config \
  --add-dir <this package> --permission-mode dontAsk --tools Read,Grep,Glob,WebSearch,WebFetch \
  --allowedTools WebSearch,WebFetch

agy --print="$PROMPT" --output-format json --model gemini-4-neon-high --effort high \
  --sandbox --settings '{"agentMode":"","toolPermission":"proceed-in-sandbox","enableTerminalSandbox":true,"allowNonWorkspaceAccess":false,"permissions":{"allow":["read_file(*)","read_url(*)"],"deny":["write_file(*)","execute_url(*)","download_url(*)","mcp(*)"]}}'
```

- **Resume** with the ID from the first run, and keep the rest of the command the same, or a
  resumed review could write: `codex exec resume <thread_id>` in place of `codex exec`,
  `--resume <session_id>` for `claude`, `--conversation <conversation_id>` for `agy`.
- **Model and effort:** names change. List them with `codex debug models` or `agy models`;
  an `agy` name ends in its effort, so pass the same one. `claude` takes `opus` or `sonnet`.
- **Result:** use `agy`'s `response` only when `status` is `SUCCESS`, and `claude`'s `result`
  only when `is_error` is false.
- **Worker:** for `codex`, use `workspace-write`. For `claude`, use `acceptEdits` and leave out
  `--tools`. For `agy`, leave out the last line. Their saved permissions still apply, and
  what needs their OK is refused. Never add a flag that skips permissions.

Makers' pages: [Codex](https://learn.chatgpt.com/docs/codex/cli),
[Antigravity](https://antigravity.google/docs/cli/headless),
[Claude Code](https://code.claude.com/docs/en/headless).
