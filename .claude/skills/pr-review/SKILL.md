---
name: pr-review
description: Reviews a git diff or pull request for bugs, regressions, security issues, and missing tests. Use when the user asks for a PR review, a code review, or to check a branch before merge.
when_to_use: Trigger phrases include review this PR, review my diff, check this branch, anything I should fix before I merge, look at this pull request.
argument-hint: "[branch-or-PR]"
allowed-tools: Read Grep Glob Bash
---

Review the change. Do not rewrite the code unless the user asked you to apply fixes.

## Ground the review

1. If `$ARGUMENTS` is a branch or PR number, inspect that range. Otherwise review `git diff` against the repo's default branch (`main` or `master`), falling back to `git diff HEAD` and `git status` if the tree is dirty and there is no unique default branch.
2. Read the actual diff and the surrounding code you need to judge it. Do not review from memory or from open files alone.
3. If the diff is empty, say so and stop.

## Report, in this order

- **Critical:** correctness bugs, data loss, auth gaps, secret leaks, breaking API changes
- **Should fix:** missing tests for a behavior change, perf or a11y regressions, error handling gaps
- **Consider:** style or structure nits that are not blocking

For each finding, cite the file and the line or symbol, say why it matters, and suggest a concrete fix. If you have no findings in a severity, write "none."

## Checks that generic reviews skip

- Does a Server Action or Route Handler mutate or return private data without an auth check?
- Are `params`, `searchParams`, `cookies()`, or `headers()` awaited in Next.js 16+ code?
- Did a new interactive element land as a clickable `div` or `View`?
- Is there a test for the behavior that changed, not just a snapshot update?
- Any new secret, token, or `.env` value in the diff?

Do not compliment the code. Do not ask to "LGTM" a change you have not read.
