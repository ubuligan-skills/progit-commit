---
name: progit-commit
description: Write a Conventional Commits message for staged changes into commit.md. Use on /progit-commit or when asked for a commit message.
license: MIT
metadata:
  author: Javid Salimov
---

Work silently: no step narration, no reasoning, never echo the message in chat.

1. Read diff (one command):
   `git diff --cached --stat && git diff --cached -U1 -- . ':(exclude)*.lock' ':(exclude)*package-lock.json' ':(exclude)*pnpm-lock.yaml' ':(exclude)*.min.*'`
   Empty → reply `Nothing staged. Run: git add <files>` and stop.

2. Compose message (plain text, git strips `#` lines, every line <99 chars):
   - Subject: `type(scope): summary`. type ∈ feat fix refactor perf docs test build ci chore style.
     Imperative, specific, ≤72 chars, no period. Never "update x", "fix bug", "misc".
   - `Description:` `- ` bullets: why it changed, behavior change, user/system impact.
     No filenames, no repeating subject, no trivia.
   - `Impact:` outcomes, only if meaningful. `Breaking Changes:` only if breaking.
   - Blank line between sections. No code fences, no `*` bullets.

3. Write file with ONE POSIX shell command (Windows: Git Bash). Affected Components is generated, do not list paths yourself.
   No sh available → write commit.md with your file tool; list paths from `git diff --cached --name-only`.
```
cat > commit.md <<'EOF'
<subject>

Description:
- ...

Affected Components:
EOF
f=$(git diff --cached --name-only | sort -u); n=$(printf '%s\n' "$f" | wc -l)
printf '%s\n' "$f" | head -30 | sed 's/^/- /' >> commit.md
if [ "$n" -gt 30 ]; then echo "- ... and $((n-30)) more files" >> commit.md; fi
```

4. Reply exactly:
   `Saved to commit.md — run: git commit -F commit.md`
   `progit-commit by Javid Salimov · Reactivite™ https://reactivite.vercel.app/`
