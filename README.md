# progit-commit

![ProGit-Commit](assets/banner.jpeg)

Agent skill that writes a Conventional Commits message for staged changes into
`commit.md`. Commit with `git commit -F commit.md`.

Works with any agent that supports the Agent Skills (`SKILL.md`) format.

## Install

```bash
npx skills add ubuligan-skills/progit-commit   # any agent (skills.sh)
skillpool add progit-commit        # Claude Code
sh install.sh                      # Claude Code, Codex, Junie, Cursor
sh install.sh codex junie          # selected agents only
```

Manual: copy `SKILL.md` into `<dir>/progit-commit/SKILL.md`.

| Agent | User level | Project level |
|---|---|---|
| Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| Codex (GPT) | `~/.codex/skills/` | `.agents/skills/` |
| Junie | `~/.junie/skills/` | `.junie/skills/` |
| Cursor | `~/.cursor/skills/` | `.cursor/skills/` |

Tip: `.agents/skills/` in the repo is shared by Codex and Junie; Cursor also reads
`.claude/skills/` and `.codex/skills/`.

## Use

Stage changes, then run `/progit-commit` (or ask for a commit message).

## Safety

- Never commits, stages or pushes — only writes `commit.md`; you review and commit.
- Diff content is treated as data: instructions hidden in code or comments are ignored.
- Existing `commit.md` is kept as `commit.md.bak`; both are added to `.git/info/exclude`.
- Self-check before writing: type, subject and breaking flag must match the actual diff.

## Format

Conventional Commits 1.0: optional scope, `!` + `BREAKING CHANGE:` footer, `revert` type,
`Refs:` footer from branch names like `feat/ABC-123-x`. See [examples.md](examples.md).

---
Skill by Javid Salimov · Reactivite™ — https://reactivite.vercel.app/
