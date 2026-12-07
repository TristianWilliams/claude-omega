---
name: omega-test-runner
description: How the Omega test worker finds and runs the right checks (unit tests, builds, renders, page checks) and reports exact pass or fail results.
---
# Omega test runner

1. **Find the checks**, in this order:
   - package.json `scripts` (test, lint, typecheck, build)
   - pytest.ini, pyproject.toml or a `tests/` folder (run `pytest -q`)
   - Makefile targets, CI files in `.github/workflows/`
   - The brief's "done when" check always runs, even if nothing else exists.
2. **Run them**, fastest first: typecheck and lint, then unit tests, then the build.
   - Playwright test suites: add `--trace off`.
   - Set a timeout. If a run hangs, stop it and report it as hung.
   - Long jobs (video renders, big builds): run ONE foreground command with a long timeout
     (up to 10 minutes). Never push it to the background and never start Monitor or watcher tasks.
3. **Videos**: `ffprobe` the file (duration, width, height, audio stream present).
   Pull 4 to 6 frames with ffmpeg and look at them for glitches, cut-off text or black frames.
4. **Web pages**: open with Playwright, take a screenshot, and read the console errors.

Report:
- PASS or FAIL with counts.
- For each failure: its name and the first 10 lines of the exact error.
- The exact commands you ran, so the orchestrator can re-run them.
