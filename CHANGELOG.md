# Changelog

This file lists the changes of each VCP Desk agent release, newest first.

## v0.1.2 (2026-12-22)

A Claude review now uses only the tools that the agent gives it. The agent starts Claude Code without your own settings files, so a tool that you allow there, such as `Bash`, is not available in a review.

If your Claude Code login comes from `apiKeyHelper` or `env` in a settings file, run `claude auth login` before you upgrade.

## v0.1.1 (2026-12-22)

A release with no change in the agent. It checks that `vcp-desk-agent upgrade` works on macOS and Linux.

## v0.1.0 (2026-12-22)

The first release of the VCP Desk agent, for macOS on Apple silicon and for Linux on x64.

- It connects to your VCP Desk account and runs the Claude reviews on your machine.
- `vcp-desk-agent upgrade` installs the newest release after it checks its signature.
- `vcp-desk-agent version` prints the installed version.
