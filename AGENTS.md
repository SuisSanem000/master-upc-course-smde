@[Workspace Rules](ai-assistant/doc/RULES.md)

## Core Directives Summary

- **Standard Workspace Layout**: Keep only `AGENTS.md`, `README.md`, `ai-assistant/` (`doc/` and `logs/` only), `projects/`, and `resources/` at the workspace root (plus optional untouched `<coursename>.pdf`). Never create or recreate `.agents/`.
- **Read-Only Resources**: `resources/` is strictly read-only. Never create, edit, move, rename, delete, `git add`, or `git commit` anything inside `resources/`.
- **Startup & Resume Order**: On startup or resume, read [README.md](README.md), [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md), [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md), and ONLY the single most recent `.md` file in the latest `ai-assistant/logs/YYYY-MM-DD/` folder.
- **Documentation & Links**: Start every created or updated `.md` file (except `AGENTS.md`) on line 1 with `## Table of Contents` using working, descriptive anchor links. Use clean relative clickable Markdown links only (never `file:///Users/...` absolute paths or raw unlinked addresses). Write concisely in plain B2-level English.
- **Workflow & Verification**: Plan first and wait for `"go"` before writing implementation code, executing jobs, or building deliverables. Apply triple verification before finalizing any deliverable.
- **Git & Security**: Exclude `**/github-clone/`, `projects/**/github-clone/`, and `resources/**/github-clone/` in `.gitignore`. Verify no nested `.git` directories exist in `projects/`. Leave AI edits inside `projects/**/github-clone/` uncommitted for `git diff` review. Commit workspace changes locally after every turn, never run `git push` unless explicitly instructed, and never log or commit secrets.
- **Daily Log & One-Link Reply**: On every turn, save the full detailed response in the next sequential `ai-assistant/logs/YYYY-MM-DD/<n>.md` file, and reply in chat ONLY with a single clickable link to that log file (no extra chat text or summaries).
