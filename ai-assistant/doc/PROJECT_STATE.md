## Table of Contents

- [Course Overview and Grading](#course-overview-and-grading)
- [Projects Status Summary](#projects-status-summary)
- [Read-Only and Reference Resources Summary](#read-only-and-reference-resources-summary)
- [Readiness Notes](#readiness-notes)

# SMDE Global Project State

## Course Overview and Grading

- **Course**: Statistical Modelling & Design of Experiments (SMDE - MIRI, Fall 2026) at FIB - UPC.
- **Grading Breakdown**: 80% Practical Assignments + 20% Final Exam (no midterm exam).
  - **40% Statistics Practicals** (Prof. Nihan Acar-Denizli): Questions 1–4.
  - **40% Discrete Simulation Practicals** (Prof. Pau Fonseca Casas): Practical 2 / GPSS Simulator.
  - **20% Final Exam**: FIB January 2027 exam period (no cheat sheet or open-book permission found in official docs).
- **Reference**: [SMDE course grading overview.md](SMDE%20course%20grading%20overview.md).

## Projects Status Summary

| Project / Milestone | Folder | Deadline | Status | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Homework Assignment 1 (Q1–Q3) | [projects/1-homework/](../../projects/1-homework/README.md) | Nov 19, 2026 | **Delivered / Archived** | Uploaded by Xiang on Nov 19, 2026 (`19:24`). |
| Assignment 1 — Question 4 (PCA Report) | [projects/3-q4/](../../projects/3-q4/README.md) | **Jan 3, 2027** | In progress (Tosia: Q4a & Q4b) | Max 6p PDF + R script + dataset. `R/Q4.R` and appendix tables/figures already in `SMDE-Labs` (`9c23706`). Simin offered review/check. |
| Final Project — Practical 2 (GPSS Simulator) | [projects/4-final-project/](../../projects/4-final-project/README.md) | **Jan 18, 2027** | In progress (**Simin: Part 3 open**) | Labs 2, 4, 5 already have tables/code in `GPSS-simulator` (`c0bcb59`). **Part 3** (`src/` event-scheduling engine & `report/sections/lab3.tex`) is still open. |
| Final Exam (20%) | [projects/2-final-exam-preparation/](../../projects/2-final-exam-preparation/README.md) | Jan 2027 | All 4 PDFs Ready | Summary guides (27p) + original material (26p) with 2020–2025 past exams. Audit confirmed **no cheat sheet allowed**. |

## Read-Only and Reference Resources Summary

Non-repository files in `resources/` are committed locally in the parent `SMDE` repo (user pushes manually). Active `.git` repos in `resources/SMDE-github-repositories/` remain ignored in `.gitignore`:

- `resources/3-q4/`: Complete Q4 / PCA defining files (7 files, no repo code).
- `resources/4-final-project/`: Complete Practical 2 / GPSS defining files and lecture slides (12 files, no repo code).
- `resources/course materials/`: Full Sessions 1–29, datasets, notes, and labs.
- `resources/final-exams/`: 5 official UPC/FIB past final exams (`2020-01` to `2025-06`).
- `resources/homework assignments/homework1-deliver 19th of november/`: Original Assignment 1 prompts, historical backups, and earlier WhatsApp logs.
- `resources/apps/`: Local installers (git-ignored).

## Readiness Notes

- Root layout matches native Antigravity IDE standards (`AGENTS.md`, `README.md`, `SMDE.code-workspace`, `ai-assistant/doc/`, `ai-assistant/logs/`, `projects/`, `resources/`).
- `GPSS-simulator` and `SMDE-Labs` are wired into `SMDE.code-workspace` as sibling folders with their own Git panels.
- `GPSS-simulator/.vscode/settings.json` has a local-only `--skip-worktree` override setting `/usr/bin/python3` on macOS (global IDE User settings untouched).
- `AGENTS.md` and `ai-assistant/doc/RULES.md` now specify committing non-repo `resources/` locally while keeping nested `.git` repos ignored.
