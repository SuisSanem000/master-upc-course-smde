## Table of Contents

- [Phase 1 — Workspace Map](#phase-1--workspace-map)
- [Phase 2 — Past Final Exams Blueprint](#phase-2--past-final-exams-blueprint)
- [Phase 3 — Gap Analysis](#phase-3--gap-analysis)
- [Changes Mapped to Each PDF](#changes-mapped-to-each-pdf)

# Past Final Exam Audit & Gap Report

## Phase 1 — Workspace Map

### Past Final Exams (`resources/final-exams/`, copied to `past-tests/`)

Note: the folder is named `resources/final-exams/` (hyphenated). It contains 5 official UPC/FIB SMDE final exams:

1. `SMDE_2020-01_final_exam.pdf` (5 pages) — Regression line, ANOVA, $2^3$ DOE (Yates & direct), Activity Scanning trace ($\Delta t = 1$, exit priority).
2. `SMDE_2021-01_final_exam.pdf` (10 pages) — Multiple-choice & short questions: Process Interaction, discrete time, valid PMF, LCG full period, VV&A positivist view & verification, Type II error, heteroscedasticity funnel plot, ANOVA p-value, regression prediction, $2^4$ main effect of $B$.
3. `SMDE_2022-01_final_exam.pdf` (16 pages) — One-way ANOVA by hand (Norway/Finland/Denmark), Chi-square independence + conditional relative frequencies, Binomial "at least one" (cereal toy), aGPSS report reading (museum evacuation), $2^2$ DOE & terminating system.
4. `SMDE_2025-01_final_exam.pdf` (6 pages) — Airline contingency table (conditional probabilities + $\chi^2$), Factor Analysis/PCA eigenvalues & 2D variable circles, R ANOVA + Shapiro-Wilk/DW/BP + `LCL`/`UCL` CI output, $2^3$ chemical yield model, Event Scheduling trace (batch arrivals + scheduled maintenance).
5. `SMDE_2025-06_final_exam.pdf` (6 pages) — Stress-level × gender contingency table ($\chi^2$), ANOVA selection, 95% CIs for group means, PCA eigenvalues + variable & individual plots (25 countries), $2^{4-1}$ fractional factorial ($D = ABC$, 2 replications with random numbers), Activity Scanning trace ($\Delta t = 1$, arrival priority), terminating vs. non-terminating systems.

### Existing Generated PDFs & Sources (`projects/2-final-exam-preparation/`)

- **Summary Guides**: [SMDE - kindle.pdf](SMDE%20-%20kindle.pdf) & [SMDE - pc.pdf](SMDE%20-%20pc.pdf) — built from `work/content.tex`, `work/kindle.tex`, `work/mac_a5.tex`, `work/scale_to_a4.py`.
- **Rewritten Original Material**: [SMDE - original - kindle.pdf](SMDE%20-%20original%20-%20kindle.pdf) & [SMDE - original.pdf](SMDE%20-%20original.pdf) — built from `work/original_content.tex`, `work/original_kindle.tex`, `work/original_pc_a5.tex`, `work/scale_to_a4.py`.

## Phase 2 — Past Final Exams Blueprint

| Topic | Frequency (2020–2025) | Typical Format |
| :--- | :--- | :--- |
| ANOVA & Group Comparison | 5 / 5 exams (100%) | By-hand ANOVA, R output + diagnostics, or 95% CI overlap check |
| Design of Experiments ($2^k$ / $2^{4-1}$) | 5 / 5 exams (100%) | Main effects (direct/Yates), yield equations, $2^{4-1}$ with replications |
| Simulation Traces by Hand | 4 / 5 exams (80%) | Activity Scanning ($\Delta t = 1$) or Event Scheduling (batch + maintenance) |
| Chi-Square + Conditional Probabilities | 3 / 5 exams (100% of 2025) | Contingency table conditional % + $\chi^2$ independence test |
| PCA / Factor Analysis Plots | 2 / 2 of 2025 exams (100%) | Eigenvalues table + interpreting variable circles & individual plots |
| Regression & Diagnostics | 2 / 5 exams (2020–2021) | Line fitting, prediction, funnel plot heteroscedasticity |
| Terminating vs. Non-Terminating | 2 / 5 exams (2022, 2025-06) | Classify system & explain replication execution |
| Probability / PMF / Binomial / LCG / VV&A | 2 / 5 exams (2021–2022) | Valid PMF check, Binomial $1-P(0)$, Hull–Dobell, VV&A errors & views |

## Phase 3 — Gap Analysis

1. **Gap 1 — Hand-Simulation Trace Procedures (High Impact)**: Existing guides explained engines conceptually but did not teach how to write an **Activity Scanning** trace ($\Delta t = 1$, rounding times, exit vs. arrival priority) or an **Event Scheduling** trace (batch arrivals + scheduled maintenance + bottleneck analysis) by hand.
2. **Gap 2 — Terminating vs. Non-Terminating Systems (High Impact)**: Tested in both 2022 and June 2025; missing clear definition and replication rules (independent seeds vs. warm-up).
3. **Gap 3 — Constructing a $2^{4-1}$ Fractional Factorial Design (High Impact)**: Tested in June 2025 (`D = ABC`, 8 runs, 2 replications with random numbers). Existing guides only defined fractional factorials at high level without showing how to build the 8-run table and average replications.
4. **Gap 4 — Conditional Probabilities Before Chi-Square (High Impact)**: Both 2022 and Jan 2025 explicitly require computing and interpreting conditional relative frequencies ($P(\text{Row}\mid\text{Col})$) alongside the $\chi^2$ test.
5. **Gap 5 — 95% CIs for Group Means & R ANOVA Diagnostics (High Impact)**: Both 2025 exams test reading R ANOVA + Shapiro-Wilk/DW/BP outputs (including when normality fails while DW/BP pass) and comparing groups via 95% CIs ($\bar{x} \pm 1.96 s/\sqrt{n}$ or `LCL`/`UCL`).
6. **Gap 6 — PCA Variable Circle & Individual Plot Interpretation (High Impact)**: Both 2025 exams show multi-dimensional plots (`Dim 1/2/3/4`) and ask students to interpret variable circles, name axes, and read individual/group clusters.
7. **Gap 7 — Missing Worked Past Final Exam Problems (High Impact)**: Part 2 lacked worked solutions from the actual 2020–2025 final exams (note: in 2025-06 Q1c, the published exam solution used a typo `41.8` for Mild instead of the table value `41.2`; our worked solution uses the exact `41.2` value and flags the difference).

## Changes Mapped to Each PDF

| PDF Pair | Updates Applied |
| :--- | :--- |
| `SMDE - pc.pdf` & `SMDE - kindle.pdf` | Closed Gaps 1–7 inside Part 1 (Sections 2, 3, 4, 6, 8) and added **Section C: Worked Past Final Exam Problems (Q14–Q20)** in Part 2 with verified step-by-step solutions and matching 2020–2025 patterns. Preserved 100% of existing valid content and kept identical page numbering. |
| `SMDE - original.pdf` & `SMDE - original - kindle.pdf` | Closed Gaps 1–6 in full textbook depth (conditional relative frequencies, 95% CI & R ANOVA diagnostics, PCA multi-plot guide, terminating vs. non-terminating systems, full Activity Scanning & Event Scheduling hand-trace rules + worked tables, and $2^{4-1}$ construction with generator $D=ABC$ and replications). Preserved 100% of existing content and kept identical page numbering. |
