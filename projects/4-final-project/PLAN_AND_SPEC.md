## Table of Contents

- [Project Summary](#project-summary)
- [Part 3 Breakdown (Simin's Scope)](#part-3-breakdown-simins-scope)
- [Next Steps](#next-steps)

# Plan and Specification — 4-final-project

## Project Summary

| Part | Topic | Owner | Deadline |
| :--- | :--- | :--- | :--- |
| Part 1 | LCG code + report | **Xiang (XF)** | January 18, 2027 |
| Part 2 | GPSS engine | **Xiang (XF)** | January 18, 2027 |
| **Part 3** | **Event Scheduling + M/M/1 & M/M/1/K validation (code + report)** | **Simin (open `? / ?`)** | **January 18, 2027** |
| Parts 4 & 5 | Initial & Refined DoE | **Xiang (XF)** | January 18, 2027 |

## Part 3 Breakdown (Simin's Scope)

From [Second_practical.pdf](work/reference/Second_practical.pdf) (Lab Session 03) and Xiang's Dec 20–21 WhatsApp messages:

1. **Event-Scheduling Queue Simulation Engine**: Implement (or verify existing code in `GPSS-simulator`) for a queue simulation using event scheduling.
2. **Cross-Verification vs GPSS Engine**: Run multiple replications on both engines; compare averages and confidence intervals (using the same random arrival/service-time samples if possible, or discussing random variation otherwise).
3. **Theoretical Validation**: Compare simulation estimates against closed-form **M/M/1** and **M/M/1/K** queueing formulas.
4. **Deliverables & Report**: Engine code, GPSS model, run instructions, verification evidence, and the short Part 3 report section with comparison tables/discussion.

## Next Steps

1. Confirm Part 3 ownership in the WhatsApp group.
2. Run `git pull` in `GPSS-simulator`.
3. Inspect what Xiang has already built for Part 3 in `GPSS-simulator` before writing new code.
