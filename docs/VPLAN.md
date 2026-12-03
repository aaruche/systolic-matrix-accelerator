# MiniMat verification plan (vPlan)

Owner: user (verification engineer). Traces to `docs/SPEC.md` v1 rule IDs.

## How to fill this in
- One row per thing you will check. One spec rule often needs 2-3 rows (a check + a coverage point).
- **Check type:** `directed` [one hand-written scenario], `random` [many legal random scenarios], `SVA` [assertion watching every cycle], `cover` [proof the scenario happened].
- **Done when:** measurable (e.g. "0 mismatches over 800 jobs, cover hit for K=1..8").
- **Status:** `todo` / `wip` / `pass` / `fail (BUG-NNN)`.
- Verification is complete when every row is `pass`, or `waived` with a written reason.

## 1. Arithmetic (MATH)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 2. Clock / reset (CLK, RST)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 3. SPI transport (SPI)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 4. Commands (CMD)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 5. Compute / controller (COMP)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 6. Internal interfaces (IF)
| ID | Spec ref | Feature | Check type | Stimulus needed | Done when | Status |
|---|---|---|---|---|---|---|

## 7. Coverage goals (summary)
| Goal | Bins | Target |
|---|---|---|
