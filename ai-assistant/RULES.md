## Table of Contents

- [Workspace Layout](#workspace-layout)
- [State Synchronization Rules](#state-synchronization-rules)
- [Documentation and Logging Rules](#documentation-and-logging-rules)
- [Workflow and Verification](#workflow-and-verification)
- [Git Discipline and Security](#git-discipline-and-security)

# AI Assistant Operational Rules

## Workspace Layout

The root directory of the workspace must strictly follow this top-level layout:

- `ai-assistant/`: Global AI behavioral rules, configuration, environment details, workspace-wide state (`PROJECT_STATE.md`, `LATEST_CHECKPOINT.md`), and daily response logs (`logs/YYYY-MM-DD/N.md`).
- `projects/`: Isolated per-project workspaces (`projects/<project-name>/`). Each project folder contains `README.md`, `AI_CONTEXT.md`, `PLAN_AND_SPEC.md`, `work/`, and `deliverable/`.
- `resources/`: Strictly read-only reference directory for original course materials and inputs. Never create, edit, move, rename, or delete anything inside `resources/`. Never rename existing user-created directories.
- `README.md`: Concise workspace overview with latest updates at the top and a reverse-chronological activity log.
- `<coursename>.pdf` (optional): If present in the root directory, leave it untouched.

## State Synchronization Rules

- **Full Read-Only Audit**: When initializing, resuming work, or syncing state, inspect and read files across `ai-assistant/`, `projects/`, `resources/`, and the root directory.
- **Sync `ai-assistant/` Only**: Update global state files inside `ai-assistant/` (such as `PROJECT_STATE.md` and `LATEST_CHECKPOINT.md`) and root `README.md` (when logging the sync).
- **Protect `projects/`**: Never alter existing files inside `projects/` during a global state sync unless explicitly asked to work on a specific project.

## Documentation and Logging Rules

- **Mandatory TOC**: Every `.md` file created or updated must start on line 1 with `## Table of Contents` containing working anchor links.
- **Language and Clarity**: Write all `.md` files concisely in clear, plain B2-level English with short sentences and accurate facts.
- **Daily Response Log**: Save every full response (notes, task lists, summaries, and links to generated files) in a sequentially numbered file inside `ai-assistant/logs/YYYY-MM-DD/` (`1.md`, `2.md`, ...).
- **One-Link Chat Rule**: Reply in chat only with a single clickable link to that daily log file, with no extra chat text or commentary.
- **Root `README.md` Maintenance**: Update root `README.md` with a concise bulleted summary under today's date whenever meaningful work or changes occur, keeping the newest date at the top.

## Workflow and Verification

- **Concise and Authentic**: Be direct and realistic. Solve the exact requested task without unnecessary complexity.
- **Minimal Edits**: Change only required lines and preserve existing naming and formatting.
- **Plan First, Wait for "go"**: After creating or updating a plan, wait for the user to say `"go"` before writing implementation code, executing jobs, or building deliverables.
- **Questions**: Ask only non-technical informational questions (such as names, deadlines, or preferences).
- **Triple Verification**: Before finalizing any deliverable, verify that it builds or runs cleanly, check outputs against expected references, and inspect the final packaged files.

## Git Discipline and Security

- **Commit After Every Change**: Stage and create a clean local `git commit` with a short, descriptive message immediately after every change (including updates to project files, root `README.md`, and `ai-assistant/logs/` files) before replying.
- **Never Push**: Never run `git push` unless explicitly instructed by the user.
- **Secrets**: Never print, log, or hardcode passwords, tokens, or credentials in any file, script, command, or chat message.
