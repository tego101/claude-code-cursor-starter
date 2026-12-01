# Claude Code instructions

This file exists so sessions that do not read `AGENTS.md` directly still
get the same project rules. Do not duplicate those rules here.

@AGENTS.md

## Claude Code only

- Prefer the project skills in `.claude/skills/` over pasting a long procedure into the chat. Invoke them with `/skill-name` (`/pr-review`, `/write-tests`, `/ship-check`).
- The hook in `.claude/settings.json` formats edited files after `Edit` or `Write`. Treat hook output as ground truth.
- Keep this file short. If a section grows into a procedure, move it into a skill.
