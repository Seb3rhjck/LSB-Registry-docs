# EXP-0007 correction

Original result: reports/EXP-0007-RESULT.md
Finding: the zoom in the prototype scaled the pattern, not the view. At zoom 4 and 64 the images were empty (lit = 0; same hash for every empty image).
Consequence: R1 is INVALID. Equal hashes of empty images are not evidence. R2 is re-measured with the corrected reader.
Not affected: R3 (no dynamic allocation, symbol check) and R5 (control draws = 59049), and Q5 (leaf angles).
Status: INVALIDATED for R1; re-measure pending.
