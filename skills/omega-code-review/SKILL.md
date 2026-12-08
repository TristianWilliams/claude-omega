---
name: omega-code-review
description: Checklist the Omega review worker uses to judge a change, page, video or file against its brief and the project's rules. Reports real problems ranked by severity.
---
# Omega review checklist

Go through every point. Only report problems you can point to.

1. **Brief**: does it do everything the brief asked, and does the "done when" check pass?
2. **Bugs**: wrong logic, missing edge cases (empty, null, very long, zero), broken error handling.
3. **Safety**: secrets, keys or passwords in files; unsafe input handling; anything that deletes data.
4. **Rules**: the project's CLAUDE.md rules, for example its audience rules (such as kid-friendly only).
5. **Fit**: matches the existing style; no copied code that a helper already does; nothing left half-done.
6. **Look** (pages and videos): text readable and inside the frame, nothing cut off or overlapping.
   Check every picture or emoji matches what the text names, and highlight colors contrast with the background.
7. **Undo and rollback**: the "before" copy must be taken before the first change, not after. Follow every
   way out (error half-way, some fixes worked and some did not) and check it ends in a working state.
8. **Paths and URLs**: check them after decoding (`%2f`, `..`) and resolving, not as typed.
9. **Money**: the budget check runs before each paid call, and a paid job that fails after it started is
   still counted as spent. An unknown price is never counted as free.
10. **Tests**: for each fix, check its test would fail without it (undo the fix in a scratch copy and run).
    A test changed to expect new behavior: check the old expectation was not the bug's own test.

Severity:
- **High**: wrong result, crash, data loss, a secret exposed or a rule broken.
- **Medium**: an edge case that will break later.
- **Low**: small clean-ups. Mention at most 3.

Report PASS if there are no High or Medium problems.
