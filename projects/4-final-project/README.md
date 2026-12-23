## Table of Contents

- [What Is the Final Project?](#what-is-the-final-project)
- [Deadline and Repository](#deadline-and-repository)
- [Team Split (from Dec 21, 2026 WhatsApp)](#team-split-from-dec-21-2026-whatsapp)
- [What Is Your Part? (Simin)](#what-is-your-part-simin)
- [What You Will Do (When You Start)](#what-you-will-do-when-you-start)
- [Should You Do It Now?](#should-you-do-it-now)
- [Where the Files Are](#where-the-files-are)

# Final Project — Discrete Simulation (Practical 2 / GPSS Simulator)

## What Is the Final Project?

This is **Practical 2** (Discrete Simulation, Prof. Pau Fonseca Casas — 40% of the final mark, covering Lab Sessions 01–05):

- Build a **GPSS simulation engine**, verify it, and run **Design of Experiments (DoE)** studies on it.
- It is **completely separate** from Q1–Q3 and Q4 (Statistics).

## Deadline and Repository

- **Deadline**: **January 18, 2027** *(note: check Racó for the exact final submission time)*.
- **Live Git repo**: [GPSS-simulator/](../../resources/SMDE-github-repositories/GPSS-simulator/README.md) (already mounted as a sibling folder in [SMDE.code-workspace](../../SMDE.code-workspace)).

## Team Split (from Dec 21, 2026 WhatsApp)

| Part | What It Covers | Owner |
| :--- | :--- | :--- |
| Part 1 | LCG random number generator (code + report) | **Xiang (XF)** |
| Part 2 | GPSS simulation engine | **Xiang (XF)** |
| **Part 3** | **Event-Scheduling queue engine + M/M/1 & M/M/1/K validation (code + report)** | **Simin (open `? / ?`)** |
| Parts 4 & 5 | Initial ($2^k$) & Refined ($2^{k-p}$) DoE | **Xiang (XF)** |

## What Is Your Part? (Simin)

**Your part is Practical 2 — Part 3 (code + report).**

- On November 23, 2026, Xiang directly asked you to do **Session 3 (event-scheduling queue simulation engine)**.
- On December 20, 2026, Xiang added that Part 3 also includes **theoretical validation against M/M/1 and M/M/1/K**.
- On December 21, 2026, after Tosia took all of Q4 (a & b), **Part 3 (`? / ?`) is the only unassigned part left**.

## What You Will Do (When You Start)

1. **Pull latest changes** in `GPSS-simulator` (do not start from an old commit).
2. **Event-scheduling engine (code)**: Build (or check what already exists in the repo) a queue simulation using **event scheduling**.
3. **Cross-verification vs. GPSS**: Run multiple replications on both engines and compare averages and confidence intervals (using the same random inputs if possible).
4. **Theoretical validation**: Compare simulation results against closed-form **M/M/1** and **M/M/1/K** queueing formulas.
5. **Part 3 report section**: Write the short comparison report (instructions, tables, verification evidence, and discussion).
6. **Commit & push** to `GPSS-simulator` and notify your teammates in WhatsApp.

## Should You Do It Now?

No urgency to rush code today — the deadline is **January 18, 2027** (about 3.5 weeks away). However, **sending a short WhatsApp message now** to claim **Part 3 (code + report)** will keep your teammates happy and avoid confusion.

## Where the Files Are

- **Reference copies (read-only)**: `resources/4-final-project/` (all spec PDFs, lecture slides, and latest WhatsApp chat) and `work/reference/`.
- **Live Git repo (for all code/report edits)**: `resources/SMDE-github-repositories/GPSS-simulator/`.
- **This folder (`projects/4-final-project/`)**: [AI_CONTEXT.md](AI_CONTEXT.md), [PLAN_AND_SPEC.md](PLAN_AND_SPEC.md), `work/`, and `deliverable/`.
