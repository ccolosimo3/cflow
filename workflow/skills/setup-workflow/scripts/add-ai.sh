#!/bin/bash
# Adds another company's AI, so it can check work or build. See docs/OTHER-AIS.md.
#
#   add-ai.sh check codex|agy|claude    looks, and changes nothing
#   add-ai.sh add   codex|agy|claude    installs it if it's missing, then opens its sign-in page
#
# The last line is the answer: ready, needs-install, needs-sign-in, pays-per-use, no-browser,
# as-root, install-failed or sign-in-failed. Only "ready" counts as working.
#
# It runs only the maker's own installer, never as root. It never shows what the installer or
# the sign-in prints, because that can hold a name, a link or a code.

# Other shells can't stop a stuck installer and everything it started.
[ -n "${BASH_VERSION:-}" ] || exec bash "$0" "$@"
set -u
mode=${1:-} ai=${2:-}
case $ai in
  codex) url=https://chatgpt.com/codex/install.sh ;;
  agy) url=https://antigravity.google/cli/install.sh ;;
  claude) url=https://claude.ai/install.sh ;;
  *) mode= ;;
esac
case $mode in check | add) ;; *) echo "usage: add-ai.sh check|add codex|agy|claude" >&2; exit 64 ;; esac

umask 077; tmp=$(mktemp -d) || exit 1; groups=
end_group() { kill -- "-$1" 2>/dev/null || return 0; sleep 2; kill -9 -- "-$1" 2>/dev/null; }
# If this script is stopped, stop whatever it started too.
trap 'for g in $groups; do kill -9 -- "-$g" 2>/dev/null; done; rm -rf "$tmp"' EXIT
trap 'exit 1' TERM INT HUP

say() { echo "$1"; [ "$1" = ready ]; exit; }

# run <seconds> <check that ends it early> <output file> <command...>
run() {
  local ticks=$(($1 * 5)) until=$2 out=$3 n=0 pid; shift 3
  set -m; "$@" >"$out" 2>&1 </dev/null & pid=$!; set +m; groups="$groups $pid"
  while kill -0 "$pid" 2>/dev/null; do
    if [ $n -ge $ticks ] || { [ $((n % 15)) -eq 14 ] && $until; }; then
      [ $n -ge $ticks ] || sleep 2
      end_group "$pid"; break
    fi
    sleep 0.2; n=$((n + 1))
  done
  wait "$pid" 2>/dev/null; set -- $?
  groups=${groups/ $pid/}; return "$1"
}

installed() {
  bin=$(command -v "$ai" 2>/dev/null) || bin=$HOME/.local/bin/$ai
  # shellcheck disable=SC2016
  run 20 false "$tmp/version" sh -c 'exec "$0" --version 2>/dev/null' "$bin" && version=$(head -n 1 "$tmp/version") && [ -n "$version" ]
}

# 0: signed in with a subscription. 1: not signed in. 2: signed in, but billed per use.
signed_in() {
  local want
  case $ai in
    codex) want=ChatGPT; set -- login status; [ -z "${CODEX_API_KEY:-}" ] || return 2 ;;
    agy) want='Google OAuth'; set -- login --status
      [ -z "${AGY_ADC_AUTH:-}" ] || return 2
      [ -z "${GEMINI_API_KEY:-}" ] || ! grep -qs '"modelProvider"' "$HOME/.gemini/antigravity-cli/settings.json" || return 2 ;;
    claude) want='"claude.ai"'; set -- auth status ;;
  esac
  run 30 false "$tmp/status" "$bin" "$@" || return 1
  grep -q "$want" "$tmp/status" || return 2
}

startup_files() {
  (cd "$HOME" && cksum .zshrc .zprofile .zshenv .bashrc .bash_profile .profile .config/fish/config.fish 2>/dev/null)
}

[ "$mode" = check ] || [ "$(id -u)" -ne 0 ] || say as-root
need=
if installed; then
  signed_in; case $? in 0) ;; 2) say pays-per-use ;; *) need=sign-in ;; esac
else
  need=install
fi
[ -z "$need" ] || [ "$mode" = add ] || say "needs-$need"

if [ -n "$need" ]; then
  # A sign-in with no browser needs a code typed in, and nobody but the person should see one.
  if [ -n "${SSH_CONNECTION:-}" ] || { [ "$(uname)" != Darwin ] && [ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; }; then
    say no-browser
  fi
fi

if [ "$need" = install ]; then
  before=$(startup_files)
  # Save the whole script first: piping it straight into a shell can run half of one.
  curl -fsSL --proto '=https' --proto-redir '=https' --max-time 30 -o "$tmp/install.sh" "$url" 2>/dev/null || say install-failed
  run "${ADD_AI_INSTALL_SECONDS:-600}" false /dev/null \
    env PATH="$HOME/.local/bin:$PATH" CODEX_NON_INTERACTIVE=1 bash "$tmp/install.sh"
  [ "$before" = "$(startup_files)" ] || echo "changed a startup file"
  installed || say install-failed
  signed_in; case $? in 0) need= ;; 2) say pays-per-use ;; esac
fi

if [ -n "$need" ]; then
  case $ai in claude) set -- auth login --claudeai ;; *) set -- login ;; esac
  run "${ADD_AI_SIGN_IN_SECONDS:-300}" signed_in /dev/null "$bin" "$@"
  signed_in; case $? in 0) ;; 2) say pays-per-use ;; *) say sign-in-failed ;; esac
fi
echo "$bin"; echo "$version"; say ready
