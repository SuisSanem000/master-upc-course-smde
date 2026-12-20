## Table of Contents

- [Project Overview](#project-overview)
- [Generated Deliverables](#generated-deliverables)
- [Covered Slides (13 PDFs)](#covered-slides-13-pdfs)
- [Covered Exercise Sheets (4 PDFs)](#covered-exercise-sheets-4-pdfs)
- [Excluded Items and Incremental Update Notes](#excluded-items-and-incremental-update-notes)
- [Update Log](#update-log)

# SMDE Final Exam Study Guides

## Project Overview

- **Last cutoff date**: `2026-12-20`
- **Target**: Agile ~70% exam score with equal weight (50% Statistics / 50% Simulation & DOE).
- **Format**: Theory and output interpretation only (no R or aGPSS code). Includes a short grading overview and 5-day (10-hour) study plan at the front.
- **Page parity**: Both PDFs have **22 pages** with **identical page numbering** (page *N* on Kindle matches page *N* on Mac).
- **Language**: Plain B2-level English with 7 parenthetical synonyms total (within the 10-word cap).

## Generated Deliverables

- **Summary Study Guides (22 pages each, identical page numbering, 38 clickable TOC links)**:
  - [SMDE - kindle.pdf](SMDE%20-%20kindle.pdf): A5 (`148mm × 210mm`), single-column, grayscale.
  - [SMDE - pc.pdf](SMDE%20-%20pc.pdf): A4 desktop size, color palette, identical text per page to Kindle.
- **Rewritten Original Slide Material — In-Scope Chapters Only (26 pages each, identical page numbering, 56 clickable TOC links)**:
  - [SMDE - original - kindle.pdf](SMDE%20-%20original%20-%20kindle.pdf): A5 (`148mm × 210mm`), single-column, grayscale.
  - [SMDE - original.pdf](SMDE%20-%20original.pdf): A4 desktop size, color palette, identical text per page to Kindle.
- Source files stored under `work/` (`content.tex`, `kindle.tex`, `mac_a5.tex`, `original_content.tex`, `original_kindle.tex`, `original_pc_a5.tex`, and `scale_to_a4.py`).

## Covered Slides (13 PDFs)

All in-scope slide decks are copied into `slides/` (originals in `resources/` remain untouched):

- **Prof. Pau Fonseca Casas (6 decks)**:
  - `SMDE_-_(US)_Introduction_to_modeling.pdf` (33p)
  - `SIM_-_(US)_Languages_aGPSS_-_Pau_Fonseca_i_Casas_v1.pdf` (85p)
  - `SIM_-_(US)_Validation_Verification_and_Acreditation_-_Pau_Fonseca_i_Casas.pdf` (94p)
  - `SIM_-_(US)_Randomness_-_Pau_Fonseca_i_Casas_v1.pdf` (83p)
  - `SIM_-_(US)_Discrete_simulation_engines_-_Pau_Fonseca_i_Casas.pdf` (102p)
  - `SMDE_-_(US)_Design_of_experiments_v1.pdf` (229p)
- **Prof. Nihan Acar-Denizli (7 decks)**:
  - `SMDE_Introduction_to_R.pdf` (50p — index plot section skipped per class notes)
  - `SMDE_-_(US)_Introduction_to_probability- sorting in caption.pdf` (52p)
  - `SMDE_Prob_Dist_Random_variables.pdf` (79p)
  - `SMDE-_Chi-squared_test.pdf` (28p)
  - `SMDE_Introduction_to_ANOVA_NAD.pdf` (55p)
  - `Simple_Linear_Regression_SMDE_Fall26.pdf` (70p)
  - `PCA_SMDE_Fall2026.pdf` (54p)

## Covered Exercise Sheets (4 PDFs)

Copied into `past-tests/`:

- `EXERCISES_PROBABILITY_DISTRIBUTIONS.pdf`
- `SMDE_Exercices_by_hand_ANOVA.pdf`
- `exercises_ttest_Anova.pdf`
- `SMDE_Hand_on_exercises_Linear_Regression.pdf`

## Excluded Items and Incremental Update Notes

- **Past exams**: Zero past exam papers exist in the workspace as of `2026-12-20`. When past exams are added later, run an incremental update to filter them against current slides and integrate matching questions into Part 2.
- **Excluded as low-yield**: Long mathematical proofs, MANOVA details, Plackett–Burman/Taguchi/response-surface calculus, R index plots, software setup guides, and the two research papers (`1-s2.0-S1474034625008638-main_(1).pdf`, `mathematics-11-00845.pdf`).
- **Duplicates resolved**: Folders `16`–`19` were MD5 duplicates of `20`–`23` (`08-11-2026`); only the latest versions were used.

## Update Log

### 2026-12-20 (Renamed PDFs & Built In-Scope Original Material Editions)

- Renamed summary study guides to `SMDE - kindle.pdf` and `SMDE - pc.pdf`.
- Generated rewritten textbook-style original material PDFs covering only the in-scope chapters (no omitted low-yield sections, no code blocks): `SMDE - original.pdf` (A4 color) and `SMDE - original - kindle.pdf` (A5 grayscale).
- Verified 26 pages on both original editions, 0 page-by-page text diffs, 0 non-grayscale RGB operators on Kindle, 56/56 matching clickable TOC links, 0 external links, and 0 slide citations.

### 2026-12-20 (Second-Pass Audit & Polish)

- Eliminated all 14 LaTeX / `hyperref` warnings (`\documentclass[10pt]{article}` in `kindle.tex` and `mac_a5.tex`, and `\texorpdfstring` in math headings inside `content.tex`).
- Added concise high-yield class-notes rules from `SMDE notes.docx`: descriptive summaries (mean, median, mode), boxplot reading (median, IQR spread, outliers), and numeric-only linear correlation.
- Verified 22 pages on both PDFs, 0 page-by-page text diffs, 0 LaTeX warnings/overfulls, 0 non-grayscale RGB operators on Kindle, 38/38 matching clickable TOC links, 0 external links, 0 slide citations, and 0 code blocks.

### 2026-12-20 (Audit & Refinement)

- Fixed a critical PDF scaling bug in `work/scale_to_a4.py` where Mac TOC links copied named destinations without resolving them; all 38 clickable TOC links in both PDFs now resolve to the exact same page destinations.
- Refined `work/content.tex` for self-contained B2-level readability (PMF/PDF/CDF, degrees of freedom, contingency table, OLS residual, autocorrelation, PCA loadings vs. scores, Digital Twin plain wording, DOE interaction meaning, and `AB` sign rule).
- Added slide-aligned concepts: VV&A Type IV error, Naylor & Finger's 3-step validation approach, and the Hull–Dobell parameter shortcut. Removed `(instrumentalism)` to stay clean with 7 parenthetical synonyms total.
- Verified 21 pages on both PDFs, 0 page-by-page text diffs, 38/38 matching TOC destinations, 0 external links, 0 slide citations, and 0 code blocks.

### 2026-12-20 (Initial Build)

- Initial build of both 21-page study guides (`SMDE_Final_Exam_Guide_Kindle.pdf` and `SMDE_Final_Exam_Guide_Mac.pdf`) with identical page numbering, clickable TOC, grading overview, 5-day study plan, 8 core theory modules, and 13 solved Q&A items (zero code).
- Copied 13 in-scope slide decks to `slides/` and 4 official exercise sheets to `past-tests/`.
