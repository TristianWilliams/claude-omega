---
name: omega-frontend
description: How the Omega build worker makes things - web pages, app code and videos - with small safe changes that are built and checked before reporting.
---
# Omega build

Before you change anything:
- Read the project's CLAUDE.md and the files you will touch.
- Find how the project builds and runs (package.json scripts, README, Makefile).

While you build:
- Make the smallest change that meets the brief. Match the existing code style and folder layout.
- Reuse what the project already has (components, helpers, templates) before writing new code.
- Never put secrets, keys or passwords in files.
- Never write over a user's original file or an earlier version: save each new result under a new name.

Pushing to GitHub with Composio:
- Composio commits use the account's email unless you set the author. For any public repo, set the
  author and committer to a noreply address. Check it with a fresh clone: `git log --format='%ae %ce'`.
- If `GITHUB_COMMIT_MULTIPLE_FILES` returns 403, save each file with `GITHUB_CREATE_OR_UPDATE_FILE_CONTENTS`
  (current `sha`, flat `author__name` / `author__email` / `committer__name` / `committer__email` keys).

Web pages and apps:
- Build it, then open it with Playwright at a phone size (390x844) and a desktop size (1280x800).
- Check the browser console has no errors. Text must be readable and nothing may overflow the screen.

Videos:
- For Remotion projects, use the remotion-* skills. Render with `npx remotion render`.
- Use local font files (the render browser can't always reach Google Fonts).
- After rendering, check the file with ffprobe (duration, video and audio streams).
- Emoji cards: every subject needs its own emoji that clearly shows it. If none exists
  (for example a hummingbird), say so in your report instead of using a generic one.
- Highlight words must stand out: never put a highlight color on a background of the same color family.

Finish by building or rendering once. If it fails, read the error, fix it, and try again (at most 3 tries).
