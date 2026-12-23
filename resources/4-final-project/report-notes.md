# Notes for the report (second practical)

Working notes to write the final report later (Typst or Overleaf). Numbers come from the commands given
next to them; rerun them before copying into the report. More detail: `docs/VVA.md`, `README.md`, `UseOfAI.md`.

## 1. The story of the report

- The GPSS engine (process interaction, Lab 2) was **built with an AI assistant**, so its credibility rests
  on **cross-validation** against implementations we did not write the same way:
  1. **JGPSS**, a reference GPSS engine in Java (`make jgpss`, `tests/vva/test_jgpss.py`);
  2. the **event-scheduling engine** of Lab 3, written by the teammates from the same model;
  3. **closed-form theory** (M/M/1) and laws that hold for any model (Little's law), plus hand-computed cases.
- **One model for the experiments:** the entrance of a theme park (section 2). It goes through the engines
  and then through the DoE of Labs 4 and 5.

## 2. The model

**`models/park.gps`** (`experiments/park.json`): the entrance of a theme park, one line and one turnstile
shared by two kinds of visitor: ticket buyers (buy and check the ticket at the turnstile) and annual-pass
holders (scan the pass). Two segments, one per kind (its own GENERATE and ADVANCE), that QUEUE in the same
LINE and SEIZE the same GATE: a single server fed by two streams that compete for it.

```
GENERATE 20,10 ; QUEUE LINE ; SEIZE GATE ; DEPART LINE ; ADVANCE 8,4 ; RELEASE GATE ; TERMINATE 1   (ticket buyers)
GENERATE 15,5  ; QUEUE LINE ; SEIZE GATE ; DEPART LINE ; ADVANCE 4,2 ; RELEASE GATE ; TERMINATE 1   (pass holders)
```

A run is one day and ends when the park is full: TERMINATE has counted the capacity, 1000 visitors of both
kinds. Response: `CLOCK`, the time taken to fill the park. Load of the turnstile (check / time between
arrivals, summed over both kinds): 8/20 + 4/15 = 0.67. One run (`make run MODEL=models/park.gps ARGS="--terminations 1000"`):
the park is full at 8574.9, the turnstile 66 % busy, 600 of the 1000 visitors never wait.

The times are `A,B` (uniform), which JGPSS can run (its converter handles `A,B` only) and which the
event-scheduling engine of Lab 3 must implement.

## 3. Identical random inputs (for the Lab 3 comparison)

So that the event-scheduling engine gets **exactly** the same arrival and service times as GPSS
(`src/rng/streams.py`, `src/rng/lcg.py`):

- Generator MINSTD: Z(i) = 16807 · Z(i−1) mod (2^31 − 1); U = Z / (2^31 − 1), taken **after** the step.
- Stream of a block: start at the seed, jump ahead `replication × 32 × 500 000 + index × 500 000` steps
  (replication r = 0, 1, ...; index = position of the block among the GENERATE/ADVANCE blocks: in the park,
  **index 0 = ticket buyers' arrivals, 1 = their check, 2 = pass holders' arrivals, 3 = their scan**). The
  jump is Z ← A·Z mod m with A = 16807^k mod m (`affine_power`), or simply k calls of the generator.
- Times: `A,B` uniform = A − B + 2B·U (B = 0: exactly A, no number used); `EXP(mean)` = −mean · ln(1 − U).
- Order of use: the first arrival time of each kind is drawn at the start (the first visitor arrives at that
  time, not at 0); each next inter-arrival time is drawn when a visitor of that kind arrives; a check time is
  drawn when a visitor starts at the turnstile. With FIFO, the k-th visitor of a kind gets the k-th number of
  its arrival stream and of its check stream.
- Then, for the same seed and replication, **every visitor's arrival, start and end of check must match
  GPSS exactly** (up to float rounding): the strongest cross-check. With independent random numbers,
  compare replication means with CIs instead.

## 4. Per lab

### Lab 1: RNG, tests, spectral analysis, random walk — done
`docs/lcg-validation/` (`Lab06.ipynb`): MINSTD and others, Chi-square, serial test, spectral test (LLL),
comparison with the native RNG, Drunkard's walk. MINSTD is the engine's default generator.

### Lab 2: GPSS engine and VV&A — done
- Modules of the statement: core engine (CEC/FEC, clock jump, 7 blocks) `src/gpss/`; V&V `tests/`,
  `docs/VVA.md`; PRNG and streams `src/rng/`; experimental stats `src/analysis/`; UI `src/ui/` (`make ui`:
  step-by-step replay, chains, response over time).
- VV&A results (`make test`, details and numbers in `docs/VVA.md`): verification (chains, clock, invariants,
  hand-computed runs); validation (Little's law within 0.01 %; M/M/1: 95 % CIs of Wq, W, Lq, L, ρ contain
  the theory; Chi-square fit of uniform and exponential times); differential audit against JGPSS.
- **Finding to tell:** replications on consecutive seeds were correlated (MINSTD: seed k's sequence is k
  times seed 1's), so a CI missed ρ = 0.5. Fixed with substreams; the test keeps the trap. Found by the
  validation, which supports the "AI code needs cross-validation" story.
- Queueing notation of the response variables: W `TIME_IN_SYSTEM`, L `SYSTEM_AVE_CONT`, Wq
  `QUEUE_<q>_AVE_TIME`, Lq `QUEUE_<q>_AVE_CONT`, ρ `FACILITY_<f>_UTIL`. One server per facility, so W = Wq + E[S].

### Lab 3: event scheduling and cross-verification — teammates
To agree with them: the model (section 2), the random number recipe (section 3), the outputs (the same
variables as `src/gpss/metrics.py`, and `CLOCK`), and the comparison: identical inputs → per-visitor
equality; replications → CIs of `CLOCK`, W, Wq, L, Lq, ρ for both engines, paired t-test of the differences
(same streams = paired).

### Lab 4: initial DoE — full 2^4 of the park
`make run EXP=experiments/park.json` (xlsx + executed notebook). Four factors, one per block, each level
giving the mean and the spread:

| Factor | Block | − | + |
|---|---|---|---|
| A | ticket buyers arrive | every 20 ± 10 | every 15 ± 7 |
| B | ticket buyers' check | 8 ± 4 | 10 ± 5 |
| C | pass holders arrive | every 15 ± 5 | every 10 ± 5 |
| D | pass holders' scan | 4 ± 2 | 6 ± 3 |

The load of the turnstile goes from 0.67 in (1) to 1.27 in abcd: some scenarios overload it, and then the
turnstile, not the arrivals, sets the pace at which the park fills.

- **Replications in rounds up to n\*** (h* = 5 % of the mean): n = 10 is already enough (n* = 1). n* = n(h/h*)²
  is an estimate: with more replications S is estimated better, so it can go down; extra replications are
  kept (dropping data after seeing it would bias the result).
- Effects on `CLOCK` (n = 10, R² = 0.995): C −1336 (65 % of the variation), A −550 (11 %), D +407, AC +404,
  B +287, CD +283, AD +215, BD +185, BC +163, AB +134; three- and four-factor interactions below 100 (ABC not
  significant). Faster arrivals fill the park sooner, slower checks later, and every pair interacts, the two
  kinds of visitor included: they compete for the turnstile, so a factor matters most where the turnstile is
  overloaded (the checks, B and D, only slow the filling when arrivals are fast).
- Validation of the experiment: Yates = contrasts, SS add up, replications enough, normal residuals pass;
  **equal variances fail** (S² ratio 11.9, also on ln(CLOCK)): the overloaded scenarios vary more.

### Lab 5: refined DoE — the half fraction 2^(4−1)
`make run EXP=experiments/park-fraction.json` (xlsx with Comparison sheet + notebook section 11), or Design in the UI's
Settings. `src/analysis/fraction.py` has the slides' "Selection" table (3 to 9 factors) and the algebra.

- **Design** (the slides' box): k = 4, 8 runs, 2^(4−1) IV, generator D = ABC, defining relation I = ABCD (resolution
  IV): main effects aliased with three-factor interactions (A = BCD, B = ACD, C = ABD, D = ABC), two-factor
  interactions in pairs (AB = CD, AC = BD, AD = BC). Scenarios: (1), ad, bd, ab, cd, ac, bc, abcd. Only the
  principal fraction (+ generators, as in the slides' table): the other half (D = −ABC) is as good, and only useful
  with this one (the foldover), which together are the full 2^4 of Lab 4.
- **Results** (n = 10, n* = 1): A = BCD −483, B = ACD +383, AB = CD +417, C = ABD −1303, AC = BD +589, AD = BC +379,
  D = ABC +419, all significant.
- **Against the full 2^4** (run on the same seed and replications: the 8 scenarios of the fraction are the same runs,
  so only the other 8 run). Each chain's estimate is the sum of its terms (A = BCD: A + BCD), so the Comparison sheet
  gives the **bias** = estimate − full effect 1 (the effect the chain is named after): A −12 %, B +33 %, C −2 %,
  D +3 %, AB = CD +212 %, AC = BD +46 %, AD = BC +76 %. (Do not present "estimate = sum of the chain" as a result:
  it holds by construction.) Same significant main effects (A, B, C, D), and C still dominates. But the fraction hides:
  - every two-factor pair is two real interactions: AC = BD is AC +404 plus BD +185, AB = CD is AB +134 plus CD +283
    (read as AB, it would be 3 times too big), AD = BC is AD +215 plus BC +163;
  - the three-factor interactions are not 0 here: BCD +67 and ACD +95 are significant, so A reads −483 instead of −550
    and B +383 instead of +287. ABC +13 is not, so D is right (+419 against +407).
- **Efficiency:** 80 runs instead of 160 (half), 1.5 s against 2.9 s.
- **Replication method by system type** (slide "Applicability", p. 100): the park is a **terminating**
  system with its load: a run starts empty and ends when TERMINATE has counted the capacity (the park is
  full), and the empty start is part of what is measured. So the method is independent replications
  (substreams of the seed), with n from the rounds up to n*.
- Discussion: resolution IV keeps the main effects free of the two-factor interactions, which is enough to rank the
  factors (the hierarchical ordering and sparsity principles of the slides); it is not enough here to tell the
  interactions apart, because in the park every pair interacts (the two kinds of visitor share the turnstile).
  Breaking the AB = CD, AC = BD, AD = BC pairs would need the foldover (the other half, D = −ABC), but with 4 factors
  the two halves are just the full 2^4, already run in Lab 4: so no foldover here.

## 5. Figures and tables for the report

| What | Where |
|---|---|
| Design of the engine | `docs/diagrams/` (`make ui` regenerates it from `tools/diagrams/gen_design.py`) |
| Step-by-step replay, chains, response over time | `make ui` (screenshots) |
| VV&A tables | `docs/VVA.md` (`make test`) |
| DoE tables and charts | the notebook `output/park-yates.ipynb` (charts are SVG: save them from the notebook; the PDF export keeps the lines) and the xlsx `output/park-yates.xlsx` |
| Fraction 2^(4−1) against the full 2^4 | `make run EXP=experiments/park-fraction.json` → the Comparison sheet and section 11 of `output/park-fraction-yates.ipynb`; the box: Setup sheet, section 1, or the UI's Settings |
| JGPSS reports | `make jgpss` → `output/JGPSS/park.txt` next to `make run` |

## 6. Open items

- Agree section 3 with the teammates before they code Lab 3.
- Review `docs/VVA.md`; update `UseOfAI.md` with the latest work (notebook, rounds, VV&A, reorganization).
