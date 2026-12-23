## Table of Contents

- [When to Use](#when-to-use)
- [Reusable Add-Rule Prompt](#reusable-add-rule-prompt)

# Reusable Add-Rule Task Prompt

## When to Use

Copy and paste the prompt below whenever you want to add, refine, or update a workspace rule in Google Antigravity IDE (or another coding agent) with zero rule loss.

## Reusable Add-Rule Prompt

```text
Go do an add-rule task with zero rule loss.

Read `AGENTS.md`, `ai-assistant/doc/RULES.md`, `README.md`, `ai-assistant/doc/PROJECT_STATE.md`, `ai-assistant/doc/LATEST_CHECKPOINT.md`, and `.gitignore` first. Preserve every existing rule and structure—do NOT delete, shorten, or overwrite existing rules. Do NOT create the deprecated `.agents/` folder.

Add this new rule (keep `ai-assistant/doc/RULES.md` as the canonical source of truth and mirror a concise summary in `AGENTS.md`):
- <PASTE NEW RULE HERE>

After updating the rules:
- Update `README.md`, `ai-assistant/doc/PROJECT_STATE.md`, and `ai-assistant/doc/LATEST_CHECKPOINT.md` if needed.
- Save a concise summary of all changes in the next sequential `ai-assistant/logs/YYYY-MM-DD/<n>.md` file.
- Commit all changed files locally with a short descriptive message (never run `git push` on the parent repo unless explicitly asked).
- Reply in chat ONLY with a single clickable link to that daily log file.
```
