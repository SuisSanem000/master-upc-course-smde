## Table of Contents

- [Summary of Remaining Deliverables](#summary-of-remaining-deliverables)
- [Part 3 Breakdown (Simin's Scope in Practical 2)](#part-3-breakdown-simins-scope-in-practical-2)
- [Next Steps](#next-steps)

# Plan and Specification — 3-Final Project

## Summary of Remaining Deliverables

| Deliverable | Folder | Deadline | Owner |
| :--- | :--- | :--- | :--- |
| Practical 1 — Q4 (PCA Report, max 6p PDF + R script + dataset) | [Q4-PCA/](Q4-PCA/README.md) | **January 3, 2027** | **Tosia** (Q4a & Q4b) |
| Practical 2 — Final Project (GPSS Simulator, Labs 01–05) | [Final-Project-GPSS/](Final-Project-GPSS/README.md) | **January 18, 2027** | **Xiang**: Parts 1, 2, 4, 5 / **Simin**: **Part 3** |

## Part 3 Breakdown (Simin's Scope in Practical 2)

From [Second_practical.pdf](Final-Project-GPSS/work/reference/Second_practical.pdf) (Lab Session 03) and Xiang's Dec 20–21 WhatsApp messages:

1. **Event-Scheduling Queue Simulation Engine**: Implement (or verify existing code in `GPSS-simulator`) for a queue simulation using event scheduling.
2. **Cross-Verification vs GPSS Engine**: Run multiple replications on both engines; compare averages and confidence intervals (using the same random arrival/service-time samples if possible, or discussing random variation otherwise).
3. **Theoretical Validation**: Compare simulation estimates against closed-form **M/M/1** and **M/M/1/K** queueing formulas.
4. **Deliverables & Report**: Engine code, GPSS model, run instructions, verification evidence, and the short Part 3 report section with comparison tables/discussion.

## Next Steps

1. Confirm Part 3 ownership in the WhatsApp group.
2. Run `git pull` in both `GPSS-simulator` and `SMDE-Labs`.
3. Inspect what Xiang has already built for Part 3 in `GPSS-simulator` before writing new code.
