# EXP-0003 predictions (registered before execution)

Date: 2026-12-27
Question: is the expanded .lsb smaller than an equivalent HTML+CSS once compressed, and how deep can the current compiler go?

Formulas (depth d, three children per layer, two rules per leaf):
- internal layers = (3^d - 1)/2; leaves = 3^d
- nodes N = 5*3^d + 3 (includes the two root layers)
- .lsb bytes = 36 + 6N (4 strings: root, c, color, rotate)
- tokens T = 4 + 4*internal + 14*leaves + 1

| d | N | .lsb bytes | T | compile |
|---|---|---|---|---|
| 3 | 138 | 864 | 435 | accepts |
| 4 | 408 | 2484 | 1299 | accepts |
| 5 | 1218 | 7344 | 3891 | accepts |
| 6 | 3648 | 21924 | 11667 | fails: "demasiados tokens (máx. 4096)" |

H1: .lsb raw is 30-50% of HTML+CSS raw.
H2: gzip reduces the gap. Size unknown; measured.

Decision rule (fixed before running):
- If lsb_gz <= 0.8 * html_gz for d >= 4, path A is sufficient; B is a later option.
- Otherwise B becomes the priority.

Status: REGISTERED
