## Table of Contents

- [Current Status Summary](#current-status-summary)
- [Course Milestones](#course-milestones)
- [Workspace and Git Status](#workspace-and-git-status)
- [Next Actions](#next-actions)

# Latest Checkpoint (2026-12-23)

## Current Status Summary

- **Date**: December 23, 2026
- **Active Phase**: Hand-off saved after splitting `3-q4` and `4-final-project` cleanly, auditing both latest pulled Git repos (`SMDE-Labs` `9c23706`, `GPSS-simulator` `c0bcb59`), updating the `resources/` Git rule, fixing `GPSS-simulator`'s local Python interpreter via `--skip-worktree`, and auditing final exam cheat-sheet rules.
- **Q4 (PCA, due Jan 3, 2027)**: **Tosia** claimed Q4(a) & Q4(b) on Dec 21; `R/Q4.R` and appendix tables/figures are already in `SMDE-Labs` (`9c23706`). Simin has no required part (offered review/final check via WhatsApp).
- **Final Project / Practical 2 (GPSS Simulator, due Jan 18, 2027)**: Labs 2, 4, and 5 already have tables/code in `GPSS-simulator` (`c0bcb59`). **Part 3 (Event Scheduling + M/M/1 & M/M/1/K validation, code & report)** is still open (`src/` has no event-scheduling engine and `report/sections/lab3.tex` is a placeholder) — **Simin's task**.
- **Final Exam Prep (20%, Jan 2027)**: Audit confirmed **no official permission** for a cheat sheet or open-book notes (syllabus p. 10 warns unauthorized means = mark of 0). All 4 PDFs in `projects/2-final-exam-preparation/` remain untouched and ready (`SMDE - kindle.pdf` / `SMDE - pc.pdf` 27p; `SMDE - original - kindle.pdf` / `SMDE - original.pdf` 26p).

## Course Milestones

| Deliverable | Deadline | Status |
| :--- | :--- | :--- |
| Assignment 1 (Q1–Q3 Combined Report) | November 19, 2026 | **Delivered** (uploaded by Xiang) |
| Assignment 1 (Q4 PCA Report) | **January 3, 2027** | In progress (Tosia: Q4a & Q4b; `R/Q4.R` in `SMDE-Labs`) |
| Final Project — Practical 2 (GPSS Simulator) | **January 18, 2027** | In progress (XF: Parts 1, 2, 4, 5; **Simin: Part 3 open**) |
| Final Exam (20%) | January 2027 (FIB exam period) | All 4 PDFs ready; no cheat sheet permitted |

## Workspace and Git Status

- **Top-Level Structure**: `AGENTS.md`, `README.md`, `SMDE.code-workspace`, `ai-assistant/` (`doc/` and `logs/`), `projects/` (`1-homework`, `2-final-exam-preparation`, `3-q4`, `4-final-project`), `resources/` (non-repo files committed locally; `resources/SMDE-github-repositories/` git-ignored).
- **Active Git Repos** (mounted in `SMDE.code-workspace`):
  - `SMDE-Labs` (`main`, HEAD `9c23706`)
  - `GPSS-simulator` (`master`, HEAD `c0bcb59`; local-only `--skip-worktree` on `.vscode/settings.json` sets `/usr/bin/python3`)
- **Parent Git Branch**: `main` (local commits only; parent repo never pushed).

## Next Actions

1. Send the short WhatsApp message from [26.md](../logs/2026-12-23/26.md) to check in on Q4 and claim **Practical 2 — Part 3 (code & report)**.
2. If teammates ask for a Q4 check before **January 3, 2027**, review the report, 6-page PDF limit, and `R/Q4.R` in `SMDE-Labs`.
3. Once ready for **January 18, 2027**, implement **Practical 2 — Part 3** directly inside `GPSS-simulator/` (event-scheduling engine, cross-verification vs. GPSS, M/M/1 & M/M/1/K validation, and `report/sections/lab3.tex`).
4. Study for the Final Exam from `projects/2-final-exam-preparation/` (no cheat sheet allowed unless officially announced on Racó).
