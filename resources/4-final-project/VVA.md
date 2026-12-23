# Verification, validation and accreditation (VV&A) of the GPSS engine

Draft for review. Every check below is an automated test: `make test` runs all of them, and each
section says which file holds it. The numbers quoted come from those runs (MINSTD, the seeds given).

## 1. Intended use

The engine runs GPSS models of queueing systems (GENERATE, QUEUE, DEPART, SEIZE, RELEASE, ADVANCE,
TERMINATE) to estimate their performance measures: time in system, waiting times, queue contents and
facility utilisation. It feeds the design of experiments of Lab 4 (`make run EXP=...`), which needs:

- correct point estimates of those measures for a single run,
- independent replications, so that confidence intervals and the ANOVA are valid,
- the same random numbers for every scenario of an experiment (common random numbers), so that the
  differences between scenarios come from the factors.

The accreditation (section 6) is for this use only.

## 2. Conceptual model and assumptions

| Item | Assumption |
|---|---|
| World view | Process interaction: transactions move through blocks; future events chain (FEC) ordered by time, current events chain (CEC) by priority, then FIFO |
| Clock | Jumps to the next FEC time; every transaction due at that time moves to the CEC at once |
| Facilities | One server each; a refused SEIZE waits in the facility's delay queue (FIFO by default, LIFO or Random within the highest priority) |
| Times | `A,B`: uniform on A ± B; `EXP(mean)`: exponential. One random stream per GENERATE / ADVANCE block |
| Random numbers | MINSTD (Lehmer, m = 2^31 − 1, a = 16807) by default, validated in Lab 1 (`docs/lcg-validation`) |
| Statistics | Time-weighted queue content and facility busy time; per-transaction queue times; time in system from GENERATE to TERMINATE, from the start of the run (time 0, the model empty) |
| Stop | When TERMINATE has counted the termination count, or when no events are left |

## 3. Verification: is the engine built as designed?

| Check | How | Test file |
|---|---|---|
| Each block sends a transaction to the right chain (FEC, CEC, delay queue) | Fixed times (B = 0), hand-traced runs | `test_chains.py` |
| The clock never goes back; transactions due together move together, FIFO, priority first | Exact runs and a long random run | `test_clock.py` |
| Nothing is lost or duplicated | After every clock jump and every block: each transaction in one place; created = terminated + inside; block flow balance; queue and facility bounds (0 ≤ content ≤ max, one owner, utilisation in [0, 1]) | `test_invariants.py` |
| Results computable by hand | A server never busy (nobody waits); an overloaded server (waits 0, 3, 6, …); TERMINATE counting | `test_results.py` |
| Runtime errors | Each stops the run with the model line of the block | `test_errors.py` |
| The UI shows the run the engine made | The recorder's final state equals the engine's | `test_errors.py` |
| Settings | Every generator and delay discipline is reproducible; out-of-range seeds are refused | `test_settings.py` |
| Response formulas and the 2^k analysis | The response language gives the right numbers; the Yates algorithm against the slides' example; DoE results that follow theory (M/M/1 waits per scenario); the statistics against t / F tables and the slides' replication example. The xlsx formulas were checked once by recalculating them in Excel (88 formulas, section 8) | `test_response.py`, `test_doe.py`, `test_stats.py` |
| Differential audit against another engine | Same report values as JGPSS (end time, entry counts, RETRY, facility entries, utilisation and average time, queue max and entries) on fixed-time models; `make jgpss` runs every model with JGPSS for a line-by-line comparison | `test_jgpss.py` (skipped without a JGPSS clone and JDK 17+) |
| Differential audit against a third engine | Same report values as gpss.py (end time, facility entries, utilisation and average time, every queue value) on fixed integer-time models; the same utilisation (near 0.8) with random times | `test_gpsspy.py` (`make test` clones gpss.py; skipped without a clone) |

The JGPSS audit also found where JGPSS itself is wrong (queue averages once someone waits, ENTRY(0),
running past the termination count); those cases are checked by hand in `test_results.py` instead.
The gpss.py audit found that gpss.py leaves out the busy time and queue content still running at the
end of the run, and orders simultaneous events differently; its docstring lists what is compared and why.

Besides the tests, `make run ... ARGS="--trace"` prints every block entry (time, transaction, block,
model line) and `make ui` replays a run step by step with the CEC, FEC and every entity, as a trace audit.

## 4. Validation: does it give the right answers?

All in `tests/test_validation.py` and `tests/test_statistics.py` unless noted.

### 4.1 Random numbers (Module 3)

- The uniform and exponential times fit their distributions: Chi-square goodness of fit, 20
  equiprobable bins, α = 0.01, two seeds (`test_statistics.py`).
- MINSTD itself went through the Lab 1 battery: period (Hull–Dobell conditions), Chi-square uniformity
  and serial tests, the spectral test (lattice structure, LLL) and random walks
  (`docs/lcg-validation/src/Lab06.ipynb`; the conclusions are in that notebook).

### 4.2 Little's law, L = λW

The time-average number in the system L, measured independently by integrating (created − terminated)
over time, against the arrival rate λ times the mean time in system W. It holds for any arrival and
service distribution, so it checks the bookkeeping of times on every model:

| Model | Customers | L | λW | Difference |
|---|---|---|---|---|
| factory.gps | 10 000 | 2.6443 | 2.6441 | 0.01 % |
| mm1.gps | 20 000 | 1.0228 | 1.0227 | 0.01 % |

The test accepts 2 % (the edges: the run starts empty and ends with customers inside).

The queue's AVE.TIME also equals the mean of each transaction's own wait (DEPART time − QUEUE time):
4.3219 and 4.3221 on mm1.gps (5 000 customers).

### 4.3 M/M/1 against the closed form

`models/mm1.gps`: arrivals EXP(10), service EXP(5), so λ = 1/10, μ = 1/5, ρ = 0.5 and
Wq = ρ/(μ − λ) = 5, W = 1/(μ − λ) = 10, Lq = ρ²/(1 − ρ) = 0.5. Ten replications of 5 000 customers each,
95 % confidence intervals:

| Measure | Theory | Mean | 95 % CI | |
|---|---|---|---|---|
| Wq, queue AVE.TIME | 5 | 4.9503 | [4.6585, 5.2420] | contains |
| W, time in system | 10 | 9.9436 | [9.6269, 10.2603] | contains |
| Lq, queue AVE.CONT | 0.5 | 0.4925 | [0.4594, 0.5256] | contains |
| ρ, utilisation | 0.5 | 0.4962 | [0.4892, 0.5031] | contains |

Also, the long-run utilisation of a single non-overloaded server equals mean service / mean time
between arrivals for any distribution (barber: 16/18 = 0.889) (`test_statistics.py`).

## 5. Finding: consecutive seeds give correlated replications

The first M/M/1 validation ran replication r with seed r, and the confidence interval of the utilisation
did not contain ρ = 0.5:

| Replications | ρ: mean | 95 % CI |
|---|---|---|
| seeds 1, 2, …, 10 | 0.4885 | [0.4829, 0.4941]: misses 0.5 |
| substreams of seed 1 | 0.4962 | [0.4892, 0.5031]: contains 0.5 |

The cause is MINSTD: x(k+1) = a·x(k) mod m is linear, so the sequence started at seed k is exactly k
times the sequence of seed 1 (mod m). The uniforms of seed 2 are 2u mod 1, and their correlation with
those of seed 1 is about 1/2 (seed 3: 1/3, and so on). Measured over 20 000 draws: seed 2: 0.508,
seed 3: 0.338, seed 4: 0.258. Replications on consecutive seeds are therefore not independent, and the
confidence interval is too narrow.

Fix (`src/rng/streams.py`): replication r uses seed s jumped ahead r × 32 × 500 000 numbers, each block
its own 500 000-number substream within it (MINSTD holds 134 such replications). Correlation with
replication 1: 0.013, 0.006 and −0.001 for replications 2, 3 and 6. The test
`test_replications_are_independent_not_consecutive_seeds` keeps both the trap and the fix checked.

## 6. Accreditation

The engine is accepted for its intended use (section 1): estimating the performance measures of
single-server queueing networks built from the seven blocks, with independent replications and
confidence intervals, for the 2^k experiments of Lab 4. Conditions:

- use the replications of the engine (`--replications`, `make run EXP=...`, the UI's Run), not consecutive seeds;
- check the run length and the replications for each model (`make run EXP=...`: rounds up to n*);
- stay within the limitations below.

## 7. Limitations

- Only the seven blocks; no storages (multi-server), no TRANSFER, no logic. M/M/1/K (a finite queue)
  needs a refusal mechanism, so it is not validated.
- Only uniform and exponential times.
- JGPSS and gpss.py are compared on fixed-time models only, since their random numbers differ (gpss.py
  only takes integer times); with random times, only gpss.py's utilisation is compared.
- The event-scheduling engine of Lab 3 is not built yet; it will be a second, independent implementation
  to cross-check against.
- At most 31 GENERATE / ADVANCE blocks per model and 134 replications (MINSTD substreams).

## 8. Use of AI tools

The code, tests and this document were written with an AI coding assistant (Claude Code). It was
validated by: the tests above (hand-computed cases, invariants, closed forms, the slides' examples, t
and F tables); recalculating the Lab 4 workbook in Excel and comparing all 88 formulas with the
values computed in Python (largest relative difference 2·10⁻¹⁵); and reviewing the diffs. The
consecutive-seed problem in section 5 was found by this validation, not assumed.
