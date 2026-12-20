## Table of Contents

- [Latest Updates](#latest-updates)
- [Workspace Overview](#workspace-overview)
- [Activity Log](#activity-log)

# SMDE Course Workspace

## Latest Updates

- **2026-12-20**: Saved a hand-off summary in `ai-assistant/logs/2026-12-20/1.md`, updated `LATEST_CHECKPOINT.md` and `PROJECT_STATE.md` to reflect the new PCA lecture, lab, and Question 4 assignment materials (commit `7594874`), and committed locally.
- **2026-12-07**: Reorganized workspace root to match the standard layout (`ai-assistant/`, `projects/`, `resources/`, `README.md`), audited all files read-only, moved legacy `doc/` and `logs/` into their proper folders, and synced global state in `ai-assistant/`.

## Workspace Overview

This workspace organizes coursework, documentation, and project deliverables for **Statistical Modelling and Design of Experiments (SMDE)** (MIRI, FIB - UPC, Fall 2026).

- `ai-assistant/`: Global rules, environment notes, course state, checkpoints, and daily response logs.
  - [RULES.md](ai-assistant/RULES.md)
  - [PROJECT_STATE.md](ai-assistant/PROJECT_STATE.md)
  - [LATEST_CHECKPOINT.md](ai-assistant/LATEST_CHECKPOINT.md)
  - [ENVIRONMENT.md](ai-assistant/ENVIRONMENT.md)
- `projects/`: Isolated per-project workspaces (`<project-name>/README.md`, `AI_CONTEXT.md`, `PLAN_AND_SPEC.md`, `work/`, `deliverable/`).
- `resources/`: **Read-only** original course materials, datasets, assignment prompts, and historical backups.

## Activity Log

### 2026-12-20

- Saved hand-off summary in `ai-assistant/logs/2026-12-20/1.md`.
- Updated `ai-assistant/LATEST_CHECKPOINT.md` and `ai-assistant/PROJECT_STATE.md` to note the PCA course materials, `Lab_PCA.R`, Question 4 prompt, and Dec 17 last session note added in commit `7594874`.

### 2026-12-07

- Aligned root folder layout to `ai-assistant/`, `projects/`, `resources/`, and `README.md`.
- Migrated legacy `doc/` files: moved AI global configs to `ai-assistant/` and archived Homework 1 docs under `projects/homework-1-q1-q3/work/doc/`.
- Moved `logs/2026-12-06/` into `ai-assistant/logs/2026-12-06/` and removed the duplicate root grading overview file.
- Synchronized `ai-assistant/RULES.md`, `ai-assistant/ENVIRONMENT.md`, `ai-assistant/PROJECT_STATE.md`, and `ai-assistant/LATEST_CHECKPOINT.md`.

### 2026-12-06

- Initialized AI workspace configuration, environment reference, checkpoint tracking, and daily log entry `1.md`.
- Added SMDE course materials and datasets under `resources/course materials/`.

### 2026-11-18

- Completed final Question 2 LaTeX revision (`report/sections/q2.tex`) and personal SMDE backup in `resources/`.
