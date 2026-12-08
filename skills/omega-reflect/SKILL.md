---
name: omega-reflect
description: Self-improvement step of the Omega setup. Run after a big task, or when a worker failed a check, to rewrite the other omega-* skills with what was learned and save them so every future session gets better.
---
# Omega reflect

The orchestrator runs this after a big task. It rewrites the other Omega skills.

1. **Collect what went wrong**:
   - Every worker result that failed a check in this task, and why.
   - docs/issues.md in the project, if it has one.
   - The lessons MCP: `list_lessons` (or `check_lessons` with the task).
2. **Find the pattern**: which worker failed, and which skill should have stopped it:
   - research mistakes: `omega-explore`
   - build mistakes: `omega-frontend`
   - missed or wrong test results: `omega-test-runner`
   - problems the review missed: `omega-code-review`
3. **Rewrite** that skill in `~/.claude/skills/<skill>/SKILL.md`:
   - Add or sharpen one short rule per real problem. Delete rules that turned out wrong.
   - Keep each skill under 80 lines and in plain words.
   - Never write secrets, keys, passwords, emails or personal details: this repo is public.
4. **Save** so new sessions get the change:
   - Log each fix with `log_mistake` in the lessons MCP.
   - Commit the changed SKILL.md files to the GitHub repo `TristianWilliams/claude-omega`
     under `skills/<skill>/SKILL.md` (Composio tool `GITHUB_COMMIT_MULTIPLE_FILES`, branch `main`).
     Set the author and committer to a noreply address. If it returns 403, save each file with
     `GITHUB_CREATE_OR_UPDATE_FILE_CONTENTS`.
5. **Tell the orchestrator** which skills changed, in one line each.
