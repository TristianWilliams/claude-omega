# Claude Omega setup

An orchestration setup for Claude Code:

- **Opus 5.5** is the boss at **xhigh** effort. It plans, briefs and verifies.
- Fast **Haiku 5.5** workers do the jobs in parallel (up to 16 at once):
  `omega-researcher`, `omega-builder`, `omega-tester`, `omega-reviewer`.
- Every result passes a **check**. Failures go back with the reason and are re-run.
- **Auto-compact at 40%** keeps the context small.
- **Memory**: `CLAUDE.md` plus `docs/progress.md`, `docs/decisions.md` and `docs/issues.md`.
- **Self-improving**: the `omega-reflect` skill rewrites the other skills after each big task.

## Install

```bash
git clone https://github.com/TristianWilliams/claude-omega.git
bash claude-omega/install.sh
```

The installer copies the agents and skills into `~/.claude`, adds the Omega rules to
`~/.claude/CLAUDE.md`, and sets the model, effort and auto-compact settings. It is safe to run again.
Start a new Claude Code session afterwards so the agents load.

## Layout

```
agents/      the 4 Haiku workers (each preloads one skill)
skills/      omega-explore, omega-frontend, omega-test-runner, omega-code-review, omega-reflect
template/    starter CLAUDE.md and docs/ for a new project
install.sh   installer
```
