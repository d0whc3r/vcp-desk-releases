#!/bin/sh
# Installs or updates the VCP Desk agent in ~/vcp-desk-agent:
#   curl -fsSL https://d0whc3r.github.io/vcp-desk-releases/install.sh | sh
# It needs no administrator rights and changes no file outside that folder.
set -eu

RELEASE=https://github.com/d0whc3r/vcp-desk-releases/releases/latest/download
GUIDE=https://d0whc3r.github.io/vcp-desk-releases/agent

fail() {
  echo "The agent was not installed: $1" >&2
  exit 1
}

download() {
  curl -fsSL -o "$tmp/$1" "$RELEASE/$1" || fail "could not download $1."
}

sha256() {
  if command -v sha256sum >/dev/null; then sha256sum "$1"; else shasum -a 256 "$1"; fi | cut -d ' ' -f 1
}

main() {
  system="$(uname -s) $(uname -m)"
  case "$system" in
    "Darwin arm64") file=vcp-desk-agent-darwin-arm64 ;;
    "Linux x86_64") file=vcp-desk-agent-linux-amd64 ;;
    *) fail "it runs on macOS with Apple silicon and on Linux x86_64, not on $system." ;;
  esac

  # In the home folder, so the last mv replaces the old agent in one step.
  tmp=$(mktemp -d "$HOME/.vcp-desk-agent-install.XXXXXX")
  trap 'rm -rf "$tmp"' EXIT
  trap 'exit 1' HUP INT TERM
  download "$file"
  download SHA256SUMS
  expected=$(awk -v file="$file" '$2 == file { print $1 }' "$tmp/SHA256SUMS")
  [ "$(sha256 "$tmp/$file")" = "$expected" ] || fail "the checksum of the download is wrong. Try again later."

  dir=$HOME/vcp-desk-agent
  mkdir -p "$dir"
  chmod 755 "$tmp/$file"
  mv -f "$tmp/$file" "$dir/vcp-desk-agent"
  echo "Installed the VCP Desk agent $("$dir/vcp-desk-agent" version) in $dir"

  if [ -e "$dir/agent.conf" ]; then
    echo "Your agent.conf did not change. If the agent runs as a service, restart it: $GUIDE/service/"
  else
    (umask 077 && printf 'VCP_DESK_URL=\nVCP_DESK_ACCESS_KEY=\nAGENT_PORT=8797\n' >"$dir/agent.conf")
    echo "Next: put your app URL and access key in $dir/agent.conf: $GUIDE/install/"
  fi
}

# The last line, so a download that stops halfway runs nothing.
main
