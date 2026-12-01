# Claude Code + Cursor Starter (free)

_Formerly `ship-ready-lite`. Not affiliated with getshipready or its "Ship-Ready Lite"._

A free, MIT-licensed subset of the setup I actually use with Claude Code and Cursor: three checklist skills, two Cursor rules, and a hook that formats a file after the agent edits it.

I made this. I'm tego101. It is not affiliated with Anthropic, Cursor, OpenCode, Vercel, or Meta.

This is **not** the full Ship-Ready kit. The paid kit has twelve skills, four subagents, more hooks (including typecheck-on-stop), a model-picking guide, an OpenCode install path, and an optional Next.js starter. This starter is the useful part I can give away without handing over the whole pack.

- **Upgrade: Ship-Ready Kit ($27):** https://pexora.gumroad.com/l/fmryaf
- Bundle, kit plus a Next.js 16 starter ($49): https://pexora.gumroad.com/l/lporr

## What's in the starter

| Piece | Path | What it does |
| --- | --- | --- |
| `/ship-check` | `.claude/skills/ship-check/SKILL.md` | Pre-merge checklist: status, typecheck, tests, lint, leftover debug and secrets |
| `/pr-review` | `.claude/skills/pr-review/SKILL.md` | Review a diff with a severity list, including checks generic reviews skip |
| `/write-tests` | `.claude/skills/write-tests/SKILL.md` | Add focused tests using the repo's existing runner |
| Format hook | `.claude/hooks/format-after-edit.sh` + `.claude/settings.json` | After `Edit` or `Write`, format with the project's local Biome or Prettier (no network install) |
| Cursor core rule | `.cursor/rules/00-core.mdc` | Always-on working rules (`alwaysApply: true`) |
| Cursor TypeScript rule | `.cursor/rules/typescript.mdc` | Attaches to `*.ts` / `*.tsx` via `globs` |
| `AGENTS.md` + `CLAUDE.md` | project root | One short source of truth; `CLAUDE.md` imports `@AGENTS.md` |

Skills are checklists, not "you are a senior engineer" prompts.

## Install

From a clone of this repo:

```bash
./install.sh --target /path/to/your/project
./install.sh --target /path/to/your/project --dry-run
./install.sh --target /path/to/your/project --force   # backs up overwritten files as *.bak
```

The installer copies into the project you name. It does **not** write to `~/.claude`.

If the project already has `.claude/settings.json`, the installer leaves it alone unless you pass `--force`. In that case, add this `PostToolUse` block yourself so you do not wipe other hooks:

```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Edit|Write",
        "hooks": [
          {
            "type": "command",
            "command": "\"${CLAUDE_PROJECT_DIR}\"/.claude/hooks/format-after-edit.sh"
          }
        ]
      }
    ]
  }
}
```

Then, in that project:

1. Make sure `jq` is on your `PATH` (the format hook uses it to read hook input).
2. Open the project in Claude Code and try `/ship-check`.
3. In Cursor, the two `.mdc` rules should apply: core on every chat, TypeScript when a `.ts` or `.tsx` file is in context. See [Cursor rules](https://cursor.com/docs/rules).
4. If you already have an `AGENTS.md` or `CLAUDE.md`, the installer will not overwrite them. Copy over any bits you want by hand.

Hook and skill formats follow current Claude Code docs: [hooks](https://code.claude.com/docs/en/hooks-guide), [hooks reference](https://code.claude.com/docs/en/hooks), and [skills](https://code.claude.com/docs/en/skills).

## What the starter does not include

On purpose, so the paid kit still has a reason to exist:

- The other nine skills (`/perf-audit`, `/security-check`, `/a11y-pass`, `/safe-refactor`, and the rest)
- Subagents (cheap explore, reviewer, security auditor, test writer)
- Typecheck-on-stop, secret-file, and dangerous-command hooks
- The model-picking guide
- React Native, Next.js, security, performance, and a11y Cursor rules
- The Next.js 16 starter (Bundle only)

## License

MIT. See `LICENSE`. Use it in personal or commercial projects, modify it, and redistribute it.

The paid Ship-Ready kit on Gumroad is a separate product under its own license. This repository does not re-license that pack.

## Repository

The public repo is https://github.com/tego101/claude-code-cursor-starter
