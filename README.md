## Table of Contents

- [Chat Pick-Up and Hand-Off Prompts](#chat-pick-up--hand-off-prompts)
- [How to Use Rules and Tasks](#how-to-use-rules-and-tasks)
- [Latest Updates](#latest-updates)
- [Workspace Overview](#workspace-overview)
- [Activity Log](#activity-log)

# SMDE Course Workspace

## Chat Pick-Up & Hand-Off Prompts

Use these prompts when starting or closing a chat in Google Antigravity IDE:

- **Pick-Up Prompt (Start of Chat)**:
  > Read `README.md`, `ai-assistant/doc/PROJECT_STATE.md`, `ai-assistant/doc/LATEST_CHECKPOINT.md`, and ONLY the single most recent `.md` file in the latest `ai-assistant/logs/YYYY-MM-DD/` folder. Follow all rules in `AGENTS.md`, log your full response in the next sequential daily log file, commit locally without pushing, and reply ONLY with the link to that log file.
- **Hand-Off Prompt (End of Chat)**:
  > Update `ai-assistant/doc/LATEST_CHECKPOINT.md`, `ai-assistant/doc/PROJECT_STATE.md`, and root `README.md` with today's status and next actions. Save a concise hand-off summary in the next sequential `ai-assistant/logs/YYYY-MM-DD/<n>.md` file, commit locally without pushing, and reply ONLY with the link to that log file.

## How to Use Rules and Tasks

- **Open the Multi-Root Workspace**: Always open [SMDE.code-workspace](SMDE.code-workspace) (`File -> Open Workspace from File...`) instead of just the plain root folder so nested Git repositories inside `resources/` (`GPSS-simulator` and `SMDE-Labs`) appear as sibling folders with their own Source Control / Git panels.
- **Always-On Rules**: [AGENTS.md](AGENTS.md) automatically inlines [RULES.md](ai-assistant/doc/RULES.md) on every new chat.
- **Add or Update a Rule**: Copy the reusable prompt in [add-rule-task.md](ai-assistant/doc/temp-prompts/add-rule-task.md) so new rules are added with zero rule loss.

## Latest Updates

- **2026-12-23**: Saved end-of-chat hand-off checkpoint in [2026-12-23/27.md](ai-assistant/logs/2026-12-23/27.md) and synced [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md) and [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md). Both repos pulled (`SMDE-Labs` `9c23706`, `GPSS-simulator` `c0bcb59`), cheat-sheet audit completed (no permission found), `3-q4` & `4-final-project` READMEs simplified, `resources/` Git rule fixed, and local `GPSS-simulator` Python interpreter set via `--skip-worktree`.
- **2026-12-23**: Split `3-Final Project` into two completely separate folders: [projects/3-q4/](projects/3-q4/README.md) (Q4 PCA, Tosia, due Jan 3, 2027) and [projects/4-final-project/](projects/4-final-project/README.md) (Practical 2 / GPSS Simulator, Simin's Part 3, due Jan 18, 2027), with matching read-only reference copies in `resources/3-q4/` and `resources/4-final-project/`. Logged in [2026-12-23/15.md](ai-assistant/logs/2026-12-23/15.md).
- **2026-12-23**: Reviewed WhatsApp history (`2026-11-19` to `2026-12-21`) and organized the Final Project folders and reference copies. Logged in [2026-12-23/14.md](ai-assistant/logs/2026-12-23/14.md).
- **2026-12-23**: Saved end-of-chat hand-off checkpoint in [2026-12-23/3.md](ai-assistant/logs/2026-12-23/3.md) and synced [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md) and [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md) with the Jan 3, 2027 Q4 PCA deadline and next actions.
- **2026-12-23**: Added [SMDE.code-workspace](SMDE.code-workspace) with `GPSS-simulator` and `SMDE-Labs`, added reusable [add-rule-task.md](ai-assistant/doc/temp-prompts/add-rule-task.md), updated [RULES.md](ai-assistant/doc/RULES.md), [AGENTS.md](AGENTS.md), and `.gitignore` with multi-root sync, rolling log/Q&A hooks, and the active GitHub-repo override inside `resources/`. Logged in [2026-12-23/2.md](ai-assistant/logs/2026-12-23/2.md).

- **2026-12-21**: Audited all 5 past final exams (`2020-01` to `2025-06`) in `resources/final-exams/`, saved [exam-audit-report.md](projects/2-final-exam-preparation/exam-audit-report.md), closed all 7 gaps, and regenerated all 4 PDFs (`SMDE - kindle.pdf` / `SMDE - pc.pdf`, 27p each; `SMDE - original - kindle.pdf` / `SMDE - original.pdf`, 26p each). Logged in [2026-12-21/1.md](ai-assistant/logs/2026-12-21/1.md).
- **2026-12-20**: Renamed summary guides to `SMDE - kindle.pdf` and `SMDE - pc.pdf`, and generated rewritten in-scope original slide material PDFs `SMDE - original.pdf` (PC A4) and `SMDE - original - kindle.pdf` (Kindle A5) — 26 pages each with identical page numbering and 56 clickable TOC links. Logged in [9.md](ai-assistant/logs/2026-12-20/9.md).
- **2026-12-20**: Updated all workspace and log links after project folders were renamed (`homework-1-q1-q3` → `1-homework`, `final-exam-project` → `2-final-exam-preparation`). Logged in [8.md](ai-assistant/logs/2026-12-20/8.md).
- **2026-12-20**: Built SMDE Final Exam Study Guides v1 in [projects/2-final-exam-preparation/](projects/2-final-exam-preparation/README.md) (`SMDE_Final_Exam_Guide_Kindle.pdf` A5 grayscale and `SMDE_Final_Exam_Guide_Mac.pdf` A4 color) — both 22 pages with identical page numbering, equal weight, grading overview, 5-day study plan, zero code, 13 copied slide decks, and 4 official exercise sheets. Logged in [5.md](ai-assistant/logs/2026-12-20/5.md).
- **2026-12-20**: Aligned the workspace for native Google Antigravity IDE compatibility: added root [AGENTS.md](AGENTS.md) inlining `ai-assistant/doc/RULES.md`, moved all AI docs into `ai-assistant/doc/`, excluded `github-clone/` paths in `.gitignore`, fixed all relative links, and logged the update in [ai-assistant/logs/2026-12-20/3.md](ai-assistant/logs/2026-12-20/3.md).
- **2026-12-20**: Saved a hand-off summary in [ai-assistant/logs/2026-12-20/1.md](ai-assistant/logs/2026-12-20/1.md), updated `LATEST_CHECKPOINT.md` and `PROJECT_STATE.md` to reflect the new PCA lecture, lab, and Question 4 assignment materials (commit `7594874`), and committed locally.
- **2026-12-07**: Reorganized workspace root to match the standard layout (`ai-assistant/`, `projects/`, `resources/`, `README.md`), audited all files read-only, moved legacy `doc/` and `logs/` into their proper folders, and synced global state in `ai-assistant/`.

## Workspace Overview

This workspace organizes coursework, documentation, and project deliverables for **Statistical Modelling and Design of Experiments (SMDE)** (MIRI, FIB - UPC, Fall 2026).

- [AGENTS.md](AGENTS.md): Native Google Antigravity IDE rules entry point (automatically inlines `ai-assistant/doc/RULES.md`).
- `ai-assistant/`: Contains only two folders:
  - `ai-assistant/doc/`: Global rules, environment notes, course state, checkpoints, and reference docs.
    - [RULES.md](ai-assistant/doc/RULES.md)
    - [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md)
    - [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md)
    - [ENVIRONMENT.md](ai-assistant/doc/ENVIRONMENT.md)
    - [SMDE course grading overview.md](ai-assistant/doc/SMDE%20course%20grading%20overview.md)
  - `ai-assistant/logs/`: Daily response logs (`YYYY-MM-DD/<n>.md`).
- `projects/`: Isolated per-project workspaces (`<project-name>/README.md`, `AI_CONTEXT.md`, `PLAN_AND_SPEC.md`, `work/`, `deliverable/`).
- `resources/`: **Read-only** original course materials, datasets, assignment prompts, and historical backups.

## Activity Log

### 2026-12-23

- Saved end-of-chat hand-off in [27.md](ai-assistant/logs/2026-12-23/27.md) and synced [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md) & [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md).
- Drafted short, non-technical combined WhatsApp message after checking pulled `SMDE-Labs` (`9c23706`) & `GPSS-simulator` (`c0bcb59`) in [25.md](ai-assistant/logs/2026-12-23/25.md)–[26.md](ai-assistant/logs/2026-12-23/26.md), and simplified `projects/3-q4/README.md` & `projects/4-final-project/README.md` ([23.md](ai-assistant/logs/2026-12-23/23.md)).
- Audited `resources/` for exam cheat-sheet rules ([22.md](ai-assistant/logs/2026-12-23/22.md)): no official permission found; study guides kept untouched.
- Fixed `resources/` Git rule in [RULES.md](ai-assistant/doc/RULES.md) & [AGENTS.md](AGENTS.md) so non-repo files in `resources/` are committed locally while nested `.git` repos remain ignored ([20.md](ai-assistant/logs/2026-12-23/20.md)–[21.md](ai-assistant/logs/2026-12-23/21.md)).
- Split `projects/` and `resources/` into separate `3-q4/` (7 defining files) and `4-final-project/` (12 defining files) with zero repo copies ([14.md](ai-assistant/logs/2026-12-23/14.md)–[18.md](ai-assistant/logs/2026-12-23/18.md)).
- Fixed `GPSS-simulator` Python interpreter locally using `--skip-worktree` (`/usr/bin/python3`) without touching global IDE settings or team Git ([6.md](ai-assistant/logs/2026-12-23/6.md), [9.md](ai-assistant/logs/2026-12-23/9.md)–[10.md](ai-assistant/logs/2026-12-23/10.md)).
- Identified `jayblack388.markdown-copy-button` as the already-installed Markdown Copy Button extension ([7.md](ai-assistant/logs/2026-12-23/7.md)).
- Saved earlier hand-off summary in [3.md](ai-assistant/logs/2026-12-23/3.md).
- Added multi-root [SMDE.code-workspace](SMDE.code-workspace) (`GPSS-simulator`, `SMDE-Labs`), updated `.gitignore` to ignore `resources/SMDE-github-repositories/`, added reusable [add-rule-task.md](ai-assistant/doc/temp-prompts/add-rule-task.md), and updated [RULES.md](ai-assistant/doc/RULES.md) & [AGENTS.md](AGENTS.md) with zero rule loss and the active GitHub-repo override inside `resources/`. Logged in [2.md](ai-assistant/logs/2026-12-23/2.md).
- Explained the add-rule workflow and `git add` rule in [1.md](ai-assistant/logs/2026-12-23/1.md).

### 2026-12-21

- Audited all 5 past final exams (`resources/final-exams/`), copied them to `projects/2-final-exam-preparation/past-tests/`, saved [exam-audit-report.md](projects/2-final-exam-preparation/exam-audit-report.md), and regenerated all 4 study PDFs with verified 0 text diffs per pair and working TOC links. Logged in [1.md](ai-assistant/logs/2026-12-21/1.md).

### 2026-12-20

- Renamed summary PDFs to `SMDE - kindle.pdf` and `SMDE - pc.pdf`, and built rewritten in-scope original slide material PDFs `SMDE - original.pdf` and `SMDE - original - kindle.pdf` (26 pages each, identical page numbering) in [projects/2-final-exam-preparation/](projects/2-final-exam-preparation/README.md); logged in [9.md](ai-assistant/logs/2026-12-20/9.md).
- Fixed all relative links and path references after renaming project folders to `projects/1-homework/` and `projects/2-final-exam-preparation/`; logged in [8.md](ai-assistant/logs/2026-12-20/8.md).
- Built SMDE Final Exam Study Guides v1 (`Kindle` A5 grayscale & `Mac` A4 color, 22 pages each, identical page numbering) inside [projects/2-final-exam-preparation/](projects/2-final-exam-preparation/README.md) and logged details in [5.md](ai-assistant/logs/2026-12-20/5.md).
- Completed Phase 1 audit and Phase 2 plan for final exam study guides in [4.md](ai-assistant/logs/2026-12-20/4.md).
- Aligned workspace for native Antigravity IDE compatibility: created root [AGENTS.md](AGENTS.md), standardized `ai-assistant/` to `doc/` and `logs/` only, added `github-clone/` exclusions to `.gitignore`, fixed all relative links across `README.md`, `ai-assistant/doc/`, and `ai-assistant/logs/`, and logged details in [3.md](ai-assistant/logs/2026-12-20/3.md).
- Resumed workspace context and logged entry [2.md](ai-assistant/logs/2026-12-20/2.md).
- Saved hand-off summary in [1.md](ai-assistant/logs/2026-12-20/1.md).
- Updated [LATEST_CHECKPOINT.md](ai-assistant/doc/LATEST_CHECKPOINT.md) and [PROJECT_STATE.md](ai-assistant/doc/PROJECT_STATE.md) to note the PCA course materials, `Lab_PCA.R`, Question 4 prompt, and Dec 17 last session note added in commit `7594874`.

### 2026-12-07

- Aligned root folder layout to `ai-assistant/`, `projects/`, `resources/`, and `README.md`.
- Migrated legacy `doc/` files: moved AI global configs to `ai-assistant/` and archived Homework 1 docs under `projects/1-homework/work/doc/`.
- Moved `logs/2026-12-06/` into `ai-assistant/logs/2026-12-06/` and removed the duplicate root grading overview file.
- Synchronized `RULES.md`, `ENVIRONMENT.md`, `PROJECT_STATE.md`, and `LATEST_CHECKPOINT.md`.

### 2026-12-06

- Initialized AI workspace configuration, environment reference, checkpoint tracking, and daily log entry `1.md`.
- Added SMDE course materials and datasets under `resources/course materials/`.

### 2026-11-18

- Completed final Question 2 LaTeX revision (`report/sections/q2.tex`) and personal SMDE backup in `resources/`.
