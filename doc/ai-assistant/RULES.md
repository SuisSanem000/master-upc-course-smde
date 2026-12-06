## Table of Contents

- [Workspace Boundaries](#workspace-boundaries)
- [Documentation and Logging Rules](#documentation-and-logging-rules)
- [Workflow and Verification](#workflow-and-verification)
- [Git Discipline and Security](#git-discipline-and-security)
- [Related Rule Files](#related-rule-files)

# AI Assistant Operational Rules

## Workspace Boundaries

- **`resources/` is strictly read-only**: Never create, edit, move, or delete files inside `resources/`. Never rename existing user-created directories.
- **`doc/ai-assistant/`**: Stores AI rules, project state, checkpoints, and environment notes.
- **`projects/<task>/`**: Stores per-task `README.md`, `PLAN_AND_SPEC.md`, `work/`, and `deliverable/`.
- **`logs/YYYY-MM-DD/`**: Stores daily response logs (`1.md`, `2.md`, ...).

## Documentation and Logging Rules

- **Mandatory TOC**: Every `.md` file created or updated must start with `## Table of Contents` containing working anchor links.
- **Language**: Write all `.md` files concisely in clear, plain B2-level English. Keep proper names and technical terms accurate.
- **Daily Response Log**: Write the full response (notes, task lists, summaries, and file links) in `logs/YYYY-MM-DD/N.md`.
- **One-Link Chat Rule**: Reply in chat ONLY with a single clickable link to that daily log file.

## Workflow and Verification

- **Concise and Authentic**: Be direct and solve the exact task without unnecessary complexity.
- **Minimal Edits**: Change only required lines and preserve existing naming and formatting.
- **Plan First, Wait for "go"**: After creating or updating a plan, wait for the user to say `"go"` before writing implementation code, running jobs, or building deliverables.
- **Questions**: Ask only non-technical informational questions (names, deadlines, preferences).
- **Triple Verification**: Before finalizing any deliverable, verify it builds or runs cleanly, check outputs against references, and inspect the final files.

## Git Discipline and Security

- **Local Commits**: Create a clear local `git commit` after every major change (including daily log files) before replying.
- **Never Push**: Never run `git push` unless explicitly instructed by the user.
- **Secrets**: Never print, log, or hardcode passwords, tokens, or credentials.

## Related Rule Files

- [General Assistant Rules](ai-assistant-rules.md)
- [Homework Technical Rules](homework-technical-rules.md)
