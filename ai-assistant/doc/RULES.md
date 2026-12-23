## Table of Contents

- [Workspace Layout](#workspace-layout)
- [Multi-Root Workspace Sync for Git Repos in `resources/`](#multi-root-workspace-sync-for-git-repos-in-resources)
- [State Synchronization and Startup Rules](#state-synchronization-and-startup-rules)
- [Documentation and Logging Rules](#documentation-and-logging-rules)
- [Workflow and Verification](#workflow-and-verification)
- [Git Discipline and Security](#git-discipline-and-security)
- [Rule Sync and Agent Portability](#rule-sync-and-agent-portability)

# AI Assistant Operational Rules

## Workspace Layout

The root directory of the workspace must strictly follow this top-level layout:

- `AGENTS.md`: Root native Google Antigravity IDE rules entry point that inlines `ai-assistant/doc/RULES.md` on every new chat. Do not create or recreate `.agents/` (deprecated in Antigravity).
- `SMDE.code-workspace`: Single multi-root workspace file at the repository root so every active Git repository inside `resources/` appears as a sibling folder in the Explorer with its own Source Control / Git panel. Open this file (`File -> Open Workspace from File...`) instead of just the plain root folder.
- `ai-assistant/`: Must contain only two folders:
  - `ai-assistant/doc/`: Global AI behavioral rules, environment details, workspace-wide state (`PROJECT_STATE.md`, `LATEST_CHECKPOINT.md`), reusable prompts (`temp-prompts/add-rule-task.md`), and reference docs.
  - `ai-assistant/logs/`: Daily response logs (`YYYY-MM-DD/<n>.md`).
- `projects/`: Isolated per-project workspaces (`projects/<project-name>/`). Each project folder contains `README.md`, `AI_CONTEXT.md`, `PLAN_AND_SPEC.md`, `work/`, and `deliverable/`.
- `resources/`: Reference directory for original course materials, datasets, assignment prompts, and inputs. Do not edit, move, rename, or delete original course materials unless explicitly asked by the user. **Non-repository files in `resources/` must be committed locally in the parent `SMDE` repository** (the user pushes the parent repo manually).
  - **Active Git Repositories Exception**: Actual Git repositories inside `resources/` (directories containing a `.git` folder, such as `resources/SMDE-github-repositories/GPSS-simulator` and `resources/SMDE-github-repositories/SMDE-Labs`) are the active working GitHub repositories. They must remain **git-ignored and untracked in the parent `SMDE` repository** so they can be committed and pushed separately on their own remotes.
- `README.md`: Concise workspace overview with pick-up/hand-off prompts, how to use rules and tasks, latest updates at the top, and a reverse-chronological activity log.
- `<coursename>.pdf` (optional): If present in the root directory, leave it untouched.

## Multi-Root Workspace Sync for Git Repos in `resources/`

- **Automatic Startup Scan**: On every startup or resume, recursively inspect `resources/` (read-only) for any nested directories containing a `.git` folder (actual Git repositories).
- **For Each Nested Git Repo Not Yet in `SMDE.code-workspace`**:
  1. Add it to `folders` with a clear `name` and its **relative path** from the repo root (e.g., `resources/<subpath>/<repo-name>`) so it appears as a top-level sibling folder in the Explorer without moving any files on disk.
  2. Add its **full absolute path** to `git.scanRepositories` so the IDE reliably detects it and shows its own separate Git panel in the Source Control tab.
  3. Add its parent folder path (e.g., `resources/<subpath>/`) to `.gitignore` and verify `git ls-files <relative-path>` returns empty so it stays untracked in the parent repo. Never delete files on disk; if files from a nested repo were accidentally tracked earlier, ask the user before running `git rm -r --cached <relative-path>`.
  4. Notify the user clearly in the daily log: *"I found a new Git repository `<name>` inside `resources/` and added it to `SMDE.code-workspace` — open or reload the `.code-workspace` file to see it as a sibling folder with its own Git panel."*
- **Required Workspace Settings**: Keep `git.autoRepositoryDetection: true`, `git.detectSubmodules: true`, `git.detectWorktrees: true`, `git.openRepositoryInParentFolders: "always"`, `git.repositoryScanMaxDepth: 5`, `git.ignoredRepositories: []`, `scm.alwaysShowRepositories: true`, and `scm.repositories.visible: 10`.

## State Synchronization and Startup Rules

- **Startup / Resume Read Order**: On startup or when resuming work, read `README.md`, `ai-assistant/doc/PROJECT_STATE.md`, `ai-assistant/doc/LATEST_CHECKPOINT.md`, and ONLY the single most recent `.md` file in the latest `ai-assistant/logs/YYYY-MM-DD/` folder. Also run the read-only scan of `resources/` for nested `.git` repositories.
- **Full Read-Only Audit**: When initializing, reorganizing, or explicitly syncing state, inspect and read files across `ai-assistant/`, `projects/`, `resources/`, and the root directory.
- **Sync `ai-assistant/doc/` Only**: Update global state files inside `ai-assistant/doc/` (such as `PROJECT_STATE.md` and `LATEST_CHECKPOINT.md`) and root `README.md` (when logging the sync).
- **Protect `projects/`**: Never alter existing files inside `projects/` during a global state sync unless explicitly asked to work on a specific project.

## Documentation and Logging Rules

- **Mandatory TOC**: Every `.md` file created or updated (except `AGENTS.md`) must start on line 1 with `## Table of Contents` containing working, descriptive anchor links.
- **Relative Clickable Links Only**: Format every link inside `.md` files as a clean relative clickable Markdown link. Never use `file:///Users/...` absolute paths or raw unlinked addresses inside `.md` files.
- **Language and Clarity**: Write all `.md` files concisely in clear, plain B2-level English with short sentences and accurate facts.
- **Daily Response Log**: On every turn, save the full detailed response (changes, decisions, outputs, next steps, and links to generated files) in the next sequentially numbered file inside `ai-assistant/logs/YYYY-MM-DD/` (`1.md`, `2.md`, ...).
- **Automatic Daily Summary Log (Every Chat)**: If a project defines a rolling daily summary file (e.g., `doc/daily-log.md` or `<active-project>/doc/daily-log.md`), check today's `YYYY-MM-DD` heading in every chat and add or update it whenever a major task starts or finishes (2–3 short bullet points per day, newest first). Keep its `## Table of Contents` updated. No scheduled automation is needed.
- **Automatic Small Q&A Knowledge Log**: If a project defines a small Q&A file (e.g., `doc/small-qa.md` or `<active-project>/doc/small-qa.md`), whenever the user asks a quick technical question (like *"what is X?"*), append a concise plain-English answer there and update its `## Table of Contents` and glossary (if present).
- **One-Link Chat Rule**: Reply in chat only with a single clickable link to that daily log file, with no extra chat text, summaries, or commentary.
- **Root `README.md` Maintenance**: Update root `README.md` with a concise bulleted summary under today's date whenever meaningful work or changes occur, keeping the newest date at the top.

## Workflow and Verification

- **Concise and Authentic**: Be direct and realistic. Solve the exact requested task without unnecessary complexity.
- **Minimal Edits**: Change only required lines and preserve existing naming and formatting.
- **Plan First, Wait for "go"**: After creating or updating a plan, wait for the user to say `"go"` before writing implementation code, executing jobs, or building deliverables.
- **Questions**: Ask only non-technical informational questions (such as names, deadlines, or preferences).
- **Triple Verification**: Before finalizing any deliverable, verify that it builds or runs cleanly, check outputs against expected references, and inspect the final packaged files.

## Git Discipline and Security

- **Commit After Every Change**: Stage and create a clean local `git commit` with a short, descriptive message immediately after every change (including updates to project files, `AGENTS.md`, `SMDE.code-workspace`, `.gitignore`, root `README.md`, and `ai-assistant/` files) before replying.
- **Commit Non-Repo `resources/` in Parent Git**: Stage and commit all non-repository files and folders inside `resources/` (such as `resources/3-q4/`, `resources/4-final-project/`, course materials, and notes) locally in the parent `SMDE` repository. The user handles `git push` on the parent repo. Never commit nested `.git` repositories into the parent repo.
- **Active GitHub Repositories Inside `resources/`**: Work directly inside the actual Git repositories under `resources/` (e.g., `resources/SMDE-github-repositories/GPSS-simulator` and `resources/SMDE-github-repositories/SMDE-Labs`). Editing, committing, and pushing inside those repositories **is allowed when needed for tasks**. Keep their parent folder excluded in the root `.gitignore` so the parent repo never tracks them.
- **Legacy GitHub Repositories Outside `resources/`**: Remove any nested `.git` folder from legacy GitHub repository clones outside `resources/` and keep them explicitly in `.gitignore` as local legacy copies.
- **Never Push Parent Repo**: Never run `git push` on the parent `SMDE` repository unless explicitly instructed by the user.
- **Secrets**: Never print, log, or hardcode passwords, tokens, or credentials in any file, script, command, or chat message.

## Rule Sync and Agent Portability

- **Canonical Source of Truth**: Keep `ai-assistant/doc/RULES.md` as the single canonical rules file and mirror a concise always-on summary in `AGENTS.md`.
- **Cross-Agent Compatibility**: In Google Antigravity IDE, keep `@[Workspace Rules](ai-assistant/doc/RULES.md)` at the top of `AGENTS.md`. In other agents that do not support `@[...]` includes, keep the inline Core Directives Summary directly in `AGENTS.md` as plain Markdown.
- **Zero Rule Loss**: When adding rules, use [add-rule-task.md](temp-prompts/add-rule-task.md) and never delete, shorten, or overwrite existing rules unless explicitly overridden by the user.
