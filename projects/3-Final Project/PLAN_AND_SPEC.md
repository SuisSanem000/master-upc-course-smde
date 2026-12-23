## Table of Contents

- [Project Specification Summary](#project-specification-summary)
- [Lab Sessions Checklist](#lab-sessions-checklist)
- [Next Planning Steps](#next-planning-steps)

# Plan and Specification — 3-Final Project

## Project Specification Summary

Defined by [Second_practical.pdf](work/reference/Second_practical.pdf) (see also [report-notes.md](work/reference/report-notes.md) and [VVA.md](work/reference/VVA.md)):

- **Goal**: Build, verify, validate, and run DoE experiments on a custom GPSS simulation engine and an event-scheduling queue engine.
- **Target delivery date**: January 18, 2027 *(per user note)*.

## Lab Sessions Checklist

| Lab | Topic | Reference Location in `GPSS-simulator` |
| :--- | :--- | :--- |
| Lab 01 | PRNG, Chi-square & spectral testing, Drunkard's Walk | `docs/lcg-validation/`, `src/` |
| Lab 02 | GPSS Simulation Engine (CEC/FEC, core primitives, V&V) | `src/`, `models/`, `tests/`, `docs/VVA.md` |
| Lab 03 | Event-Scheduling Cross-Verification vs GPSS & M/M/1 | `src/`, `tests/` |
| Lab 04 | Initial $2^k$ Factorial DoE | `experiments/`, `models/` |
| Lab 05 | Refined Fractional Factorial DoE & Replication | `experiments/`, `report/` |

## Next Planning Steps

1. Review current progress inside [GPSS-simulator/README.md](../../resources/SMDE-github-repositories/GPSS-simulator/README.md) and `report/`.
2. Confirm which deliverables from Lab Sessions 01–05 still need work before **January 18, 2027**.
3. Handle **Assignment 1 — Q4 (PCA Report, due January 3, 2027)** separately inside `SMDE-Labs` (or a dedicated Statistics folder).
