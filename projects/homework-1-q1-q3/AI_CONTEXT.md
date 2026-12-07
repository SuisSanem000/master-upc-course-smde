## Table of Contents

- [Dataset Summary](#dataset-summary)
- [Required Tools and R Packages](#required-tools-and-r-packages)
- [LaTeX Conventions](#latex-conventions)
- [Reference Documents](#reference-documents)

# Homework 1 — AI Technical Context

## Dataset Summary

- **Raw File**: `bodyPerformance.csv` (13,393 rows, 12 columns).
- **Cleaned Dataset**: `bodyPerformance_clean.csv` (13,365 rows; 28 medically impossible rows excluded).
- **Age Categories**: `<30`, `30-39`, `40-49`, `50+` (`right = FALSE` at cut points 30, 40, 50).

## Required Tools and R Packages

- **Core CRAN Packages**: `car` (`leveneTest`, `vif`, `Boxplot`), `lmtest` (`bptest`, `dwtest`), and `agricolae` (`LSD.test`), plus base `stats` (`t.test`, `var.test`, `chisq.test`, `aov`, `lm`, `TukeyHSD`, `pairwise.t.test`, `shapiro.test`).
- **Scripting Architecture**: Dual export (`save_table`, `save_figure`) to `report/` and `UPC_Template/`, with console logs captured via `sink()`.

## LaTeX Conventions

- **Main Template**: `UPC_Template/ociamthesismain.tex` with modular files `sections/q1.tex`, `sections/q2.tex`, `sections/q3.tex`, and `sections/appendix.tex`.
- **Page Limit**: Strict maximum of 12 pages.
- **Writing Rules**: One sentence per line in `.tex` files, monospace variable names (`\texttt{...}`), and units formatted with `\,`.

## Reference Documents

- [homework-technical-rules.md](work/doc/legacy-ai-assistant/homework-technical-rules.md): Full technical rules and medical filtering thresholds.
- [course-context.md](work/doc/course-overview/course-context.md): Complete statistical formulas and decision rules for Q1–Q3.
- [assignment-1-guide.md](work/doc/homeworks-overview/assignment-1-guide.md): Question-by-question points and requirements.
