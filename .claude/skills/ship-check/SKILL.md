---
name: ship-check
description: Runs pre-merge checks — status, typecheck, tests, lint, secret scan, and leftover debug — and reports what is not ready to ship. Use when the user asks if a change is done, ready to merge, or ready to ship.
when_to_use: Trigger phrases include ship check, ready to merge, is this done, pre-merge, before I PR, can I ship this.
disable-model-invocation: false
allowed-tools: Read Grep Glob Bash
---

Verify the current change is actually done. Do not start new features.

## Run, in order

1. `git status` and `git diff` (and the branch diff against the default branch if one exists). Summarize what will ship.
2. Typecheck (`npm run typecheck` or `npx tsc --noEmit` if that is the project script).
3. Lint, using the project's script — not `next lint`.
4. The tests that cover the changed area. If no test was added for a behavior change, flag it.
5. Search the diff for leftover `console.log`, `debugger`, `TODO(ship)`, `FIT` / `xit` / `test.only`, and obvious secrets (`AKIA`, `BEGIN PRIVATE KEY`, `sk-`, `.env` values).
6. If hooks already ran format or typecheck, still run tests yourself and say which hooks already reported.

## Report

```
Ready: yes / no
Checks run: ...
Failures: ...
Missing tests: ...
Secret or debug leftovers: ...
Manual steps still on the user: ...
```

If something cannot run in this environment, list it as unverified, not passed.
