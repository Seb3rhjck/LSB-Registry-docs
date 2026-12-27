# EXP-0003 result

Date: 2026-12-27
Predictions: reports/EXP-0003-PREDICTIONS.md (registered before the run)

Observed (sh exp/run_exp0003.sh):
- d=3: lsb_raw=864 lsb_gz=93 html_raw=1882 html_gz=271
- d=4: lsb_raw=2484 lsb_gz=114 html_raw=5635 html_gz=562
- d=5: lsb_raw=7344 lsb_gz=165 html_raw=17182 html_gz=1486
- d=6: compile FAILS ("demasiados tokens (máx. 4096)"); html_raw=51931 html_gz=4307

Hypotheses:
- Size formulas: CONFIRMED (exact match, d=3 to 5).
- Token failure at d=6: CONFIRMED.
- H1 (lsb_raw/html_raw in 30-50%): CONFIRMED (45.9, 44.1, 42.7%).
- Decision rule (lsb_gz <= 0.8 * html_gz, d=4,5): MET (0.20, 0.11).

Limitation: the HTML+CSS baseline is naive (one id and one CSS rule per leaf). The decision is PROVISIONAL until EXP-0004 uses a reasonable baseline.

Derived: the binding limit for depth is tokens, not nodes. Tokens for d=6 is about 11667; for d=7 about 35000. REV5 16384 unlocks d=6 only.

Status: PROVISIONAL
