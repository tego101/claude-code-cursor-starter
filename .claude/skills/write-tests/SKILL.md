---
name: write-tests
description: Adds focused tests for a change or bug, using the repo's existing runner and patterns. Use when the user asks for tests, coverage, a regression test, or to test a fix.
when_to_use: Trigger phrases include write tests, add coverage, regression test, unit test this, test this bug, missing tests.
argument-hint: "[file-or-behavior]"
allowed-tools: Read Grep Glob Bash Edit Write
---

Write the minimum tests that lock the requested behavior.

## Steps

1. Find how this repo tests: look at `package.json` scripts and an existing test next to the code you are changing. Match that runner, file name, and assertion style. Do not add a new framework.
2. Name the behavior under test in one sentence. If `$ARGUMENTS` is set, that is the target.
3. For a bug fix, first write a failing test that reproduces the bug, then confirm it fails for the right reason, then implement or adjust the fix, then confirm it passes.
4. For a new feature, test the user-visible or API-visible behavior and the important failure path (auth reject, validation error, empty state). Do not write a test for every line.
5. Run the relevant test file. If it fails, fix the test or the code; do not snapshot-update your way out unless the snapshot is the documented contract.
6. Report what you added, how to run it, and anything you could not test (needs a device, a secret, or a network).

## Do not

- Add snapshot tests that only prove the file rendered once.
- Mock so much of the unit that the test cannot fail.
- Hit real paid APIs or write secrets into fixtures. Use existing test helpers.
- Rewrite the production code "to make it more testable" unless the user asked for that refactor.
