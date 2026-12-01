# Project instructions

These instructions apply to every coding agent that reads `AGENTS.md`
(Claude Code, Cursor, OpenCode, Codex, Copilot, and others). Keep this
file short. Multi-step procedures live in skills, not here.

## How to work

- Read the existing code before you change it. Do not invent APIs, file paths, or props.
- Make the smallest change that solves the requested problem. No drive-by refactors.
- Prefer evidence over guesses: read the file, run the test, or cite the official docs.
- After substantive edits, run typecheck and the relevant tests. A hook may format files; do not skip tests because a hook ran.
- Do not write "you are an expert…" preamble into new files or prompts. Say what to do, then do it.
- Never commit secrets, `.env` files, private keys, or credentials.
- Do not run destructive git or shell commands (`git push --force` to a default branch, `git reset --hard`, `rm -rf` outside the repo) unless the user clearly asked for that exact command.

## Skills in this starter repo

If these skills are installed, use them instead of restating the procedure:

- Review a diff or PR: `/pr-review`
- Add tests: `/write-tests`
- Pre-merge or end-of-task checks: `/ship-check`

This is the free Claude Code + Cursor Starter, a subset of the paid Ship-Ready Kit. It does not include the full skill set, subagents, or extra hooks.
