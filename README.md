# VCP Desk releases

This repository is the public home of [VCP Desk](#what-vcp-desk-is): the releases of the VCP Desk agent, their changelog, and the public website with the documentation. The source code of the app is in a private repository.

Read the documentation at https://d0whc3r.github.io/vcp-desk-releases/.

## What you find here

| What           | Where                               | State             |
| -------------- | ----------------------------------- | ----------------- |
| Agent releases | [Releases](../../releases/latest)   | Published         |
| Changelog      | [CHANGELOG.md](CHANGELOG.md)        | Published         |
| Documentation  | [VCP Desk website](https://d0whc3r.github.io/vcp-desk-releases/) | Published         |

## What VCP Desk is

VCP Desk is a web app for automated swing trading on an [Alpaca](https://alpaca.markets/) paper account. It screens S&P 500 stocks for volatility contraction patterns (VCP), reads the market regime, sizes each entry under hard risk limits, and places bracket orders.

- It trades with paper accounts only. It refuses live Alpaca keys.
- Claude can veto an entry. It never places an order.
- A kill switch blocks new entries and cancels the open entry orders. The stops stay in place.

VCP Desk is a software tool. It gives no financial advice.

## The VCP Desk agent

The agent is one program that you install on your own machine. It connects to your VCP Desk account and runs the Claude reviews there, with your own Claude Code login.

It needs:

- macOS on Apple silicon, or Linux on x64.
- [tmux](https://github.com/tmux/tmux/wiki/Installing).
- The [Claude Code CLI](https://docs.claude.com/en/docs/claude-code/setup), logged in.
- A VCP Desk account, with an engine token from its **Settings** page.

Each release has one file for each system, a `SHA256SUMS` file, and its signature. [Install the agent](https://d0whc3r.github.io/vcp-desk-releases/agent/install/) has the steps. Compare the checksum of your download with `SHA256SUMS` before you run the agent. To get a newer release, run `./vcp-desk-agent upgrade` in the folder of the agent. It checks the signature before it installs the release.

## Get help

Open an [issue](../../issues) for a problem with the agent, a release, or the documentation. Issues here are public: never include an engine token, an API key, or account data.
