## Table of Contents

- [Course Overview and Grading](#course-overview-and-grading)
- [Projects Status Summary](#projects-status-summary)
- [Read-Only Resources Summary](#read-only-resources-summary)
- [Readiness Notes](#readiness-notes)

# SMDE Global Project State

## Course Overview and Grading

- **Course**: Statistical Modelling & Design of Experiments (SMDE - MIRI, Fall 2026) at FIB - UPC.
- **Grading Breakdown**: 80% Practical Assignments + 20% Final Exam (no midterm exam).
  - **40% Statistics Practicals** (Prof. Nihan Acar-Denizli): Questions 1–4.
  - **40% Discrete Simulation Practicals** (Prof. Pau Fonseca Casas): aGPSS practicals.
  - **20% Final Exam**: FIB January 2027 exam period.
- **Reference**: [SMDE course grading overview.md](SMDE%20course%20grading%20overview.md).

## Projects Status Summary

| Project / Milestone | Folder | Deadline | Status | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Homework Assignment 1 (Q1–Q3) | [projects/1-homework/](../../projects/1-homework/README.md) | Nov 19, 2026 | Completed / Archived | Simin handled `report/sections/q2.tex`. Nov 18 verification reported 0 LaTeX errors and an 11-page main body. Legacy guides moved from root `doc/`. |
| Assignment 1 — Question 4 (PCA Report) | Not created yet | Dec 2026 (exact day TBD) | Prompt added / Ready | Prompt and PCA lab added in `resources/course materials/26-...` to `28-...` (commit `7594874`). Ready to create `projects/homework-1-q4-pca/`. |
| Simulation Practicals (aGPSS) | Not created yet | Check Racó Practicals | Upcoming / In progress | Session 10 practical materials and aGPSS installers are in `resources/course materials/10-19102026First practical/`. |
| Design of Experiments (DOE) | Reference only | TBD | Reference added | Slides `SMDE_-_(US)_Design_of_experiments_v1.pdf` exist in `resources/course materials/24-19112026Session DOE/`. |
| Final Exam (20%) | [projects/2-final-exam-preparation/](../../projects/2-final-exam-preparation/README.md) | Jan 2027 | All 4 PDFs Updated (2020–2025 Past Exams Integrated) | Summary guides: `SMDE - kindle.pdf` & `SMDE - pc.pdf` (27p, Q1–Q20). Original material: `SMDE - original - kindle.pdf` & `SMDE - original.pdf` (26p). 5 past final exams audited & copied to `past-tests/`; see `exam-audit-report.md`. |

## Read-Only Resources Summary

All original inputs remain untouched under `resources/`:

- `resources/course materials/`: Sessions 1–29, including R labs, probability distributions, Chi-square, ANOVA, t-tests, Simple and Multiple Linear Regression, DOE, PCA slides and lab (`26-...` to `27-...`), Question 1–4 prompts (`28-...`), last session note (`29-...`), `bodyPerformance.csv`, and Session 10 aGPSS practical files.
- `resources/homework assignments/homework1-deliver 19th of november/`: Original Assignment 1 prompts, teammate `SMDE-Labs` repository backup, WhatsApp chat summaries, and Simin's Q2 revision notes.
- `resources/apps/`: Local R and RStudio installers (git-ignored).

## Readiness Notes

- The root workspace strictly matches the native Antigravity IDE layout (`AGENTS.md`, `README.md`, `SMDE.code-workspace`, `ai-assistant/doc/`, `ai-assistant/logs/`, `projects/`, `resources/`).
- Active working Git repositories inside `resources/SMDE-github-repositories/` (`GPSS-simulator` and `SMDE-Labs`) are wired into `SMDE.code-workspace` and excluded from the parent repo via `.gitignore`.
- Global rules, environment paths, reusable prompts (`temp-prompts/add-rule-task.md`), and reference docs are stored in `ai-assistant/doc/`, and historical logs are stored in `ai-assistant/logs/`.
- Ready to create a dedicated `projects/<project-name>/` workspace as soon as the user assigns the next task.
