# herdr-team

A shareable agent skill and universal multi-agent workflow guide for [Herdr](https://herdr.dev/) ([GitHub](https://github.com/herdrdev/herdr)).

Run a team of native coding agents (**Claude Code**, **Codex**, **OpenCode**, **Gemini**, **Pi**, **Grok**, **Copilot**, local models…) side by side, and let a **lead agent** open its own Herdr tabs, spawn helpers (including unattended/auto-permission modes), delegate work, and coordinate them through the plain `herdr` CLI.

- **Herdr owns the terminals and state, not the models.**
- **Every agent runs in its own native CLI**, inside a real terminal pane.
- **No MCP bridge, custom subagent runtime, or tmux hacks** — just the `herdr` CLI.
- **Swap any model or harness tomorrow** and the workflow stays the same.

---

## Install

### 1. Prerequisites (one time)

1. **Install Herdr** ([docs](https://herdr.dev/docs/install/)):
   ```bash
   curl -fsSL https://herdr.dev/install.sh | sh
   ```
2. **Install Herdr integrations** for the agents you use ([supported agents](https://herdr.dev/docs/agents/)):
   ```bash
   herdr integration install claude
   herdr integration install codex
   herdr integration status
   ```
3. **Install the official low-level `herdr` CLI skill** ([skill docs](https://herdr.dev/docs/agent-skill/)):
   ```bash
   npx skills add herdrdev/herdr --skill herdr -g
   ```

### 2. Install `herdr-team` (this skill)

Via [`skills`](https://github.com/vercel-labs/skills):

```bash
npx skills add bradflaugher/herdr-team --skill herdr-team -g
```

Or clone and link across every local agent (Antigravity, Claude Code, Codex, Crush, Pi, Hermes):

```bash
git clone https://github.com/bradflaugher/herdr-team.git
cd herdr-team
./install.sh
```

---

## How It Works

Start Herdr in your terminal:

```bash
herdr
```

Start your lead agent inside a Herdr pane (`HERDR_ENV=1`). Because the lead has both the `herdr` and `herdr-team` skills, you can either:

- **Let the lead self-provision its own team**: ask it to open a Herdr tab, start Claude Code / Codex / Gemini in auto mode, and coordinate the work; **or**
- **Pre-open helper panes yourself** (manually or scripted) and hand the lead a prompt below.

### Scripted Helper Launch Example

```bash
TAB_ID=$(herdr tab create --workspace "$HERDR_WORKSPACE_ID" --cwd "$PWD" --label team --no-focus | jq -r '.result.tab.tab_id')
P1=$(herdr tab get "$TAB_ID" | jq -r '.result.tab.pane_ids[0]')
herdr agent start coder --kind claude --pane "$P1" -- --dangerously-skip-permissions

P2=$(herdr pane split --pane "$P1" --direction right --cwd "$PWD" --no-focus | jq -r '.result.pane.pane_id')
herdr agent start reviewer --kind codex --pane "$P2" -- --full-auto
```

> **Note:** Skip-permission flags (`--dangerously-skip-permissions`, `--full-auto`, `--yolo`) let agents run commands without asking. Use them only in repos you trust, ideally on a branch or [worktree](https://herdr.dev/docs/cli-reference/#worktrees).

---

## Prompt Recipes

### Everyday Prompt (Self-Provisioned or Pre-Opened)

```text
You are the lead, running inside Herdr. Use the herdr-team skill and the herdr CLI to coordinate helper agents.

Open a new Herdr tab if needed, start Claude Code as `coder` (in skip-permissions mode) and Codex as `reviewer`.
Only `coder` edits files.

Task: <one clear sentence>

Git:
- New branch off main. Commit when the work is done.
- Open a PR. Do not merge. Do not push to main.

Stop when the PR URL exists and paste it.
```

### Stuck Recovery Prompt

If a lead tries to do everything itself, forgets to use `herdr`, or stalls on `agent_blocked`:

```text
Stop. You are inside Herdr. Use only the herdr CLI.

1. Confirm HERDR_ENV=1. If not, say so and stop.
2. Run: herdr agent list
3. Talk only to those names or pane_ids:
     herdr agent prompt <target> "<job>" --wait --timeout 600000
     herdr agent read <target> --source recent-unwrapped --lines 250
4. If a command returns agent_blocked: inspect with `herdr agent read` before acting; do not blindly retry.

Then continue the original task.
```

---

## Keyboard & Session Basics

The default prefix is `Ctrl+b` (`prefix+?` shows all bindings).

| Goal | Action |
| --- | --- |
| Detach (keep agents running) | `prefix q` (or close terminal window) |
| Reattach | `herdr` |
| Stop server and all agents | `herdr server stop` |

> **Omarchy users:** Detach is `Ctrl+Space` then `d`, and `Super+Ctrl+Return` reopens Herdr.

## Official Herdr Links

- [Docs](https://herdr.dev/docs/) · [Install](https://herdr.dev/docs/install/) · [Quick Start](https://herdr.dev/docs/quick-start/)
- [Supported Agents](https://herdr.dev/docs/agents/) · [Agent Automation](https://herdr.dev/docs/agent-automation/) · [CLI Reference](https://herdr.dev/docs/cli-reference/)
- [Troubleshooting](https://herdr.dev/docs/troubleshooting/) · [GitHub Issues](https://github.com/herdrdev/herdr/issues)

## License

MIT — see [LICENSE](LICENSE).
