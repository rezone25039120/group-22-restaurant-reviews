# Submission and Output Reconciliation

## Verified Output Alignment
All figures and tables in the Group 22 report are reconciled against `Analysis.R` (`R version 4.6.0`), `Rscript.log`, and `analysis_output/*.csv`:
- **Period**: `2019-05-07` to `2019-05-23` inclusive.
- **Sample counts**: `10,000` CSV rows -> `200` candidate rows -> `150` overlapping-day / valid-rated / per-venue rows -> `148` final unique reviewers (`shared_names = 1`).
- **Proportions**: `AB's - Absolute Barbecues` `82/88` (`93.18%`) vs `3B's - Buddies, Bar & Barbecue` `57/60` (`95.00%`); difference `-1.82` percentage points.
- **Fisher's exact test**: `min_expected = 3.649 < 5`, `p = 0.7392`, `OR = 0.7208` (95% CI `[0.112, 3.543]`), fail to reject $H_0$ at $\alpha = 0.05$.

## Submission Package Checklist
- Designated submitter: `Md Rezone Ahmed` (`rezone25039120`).
- Canvas upload items: final Group 22 report (`.docx`/`.pdf` per brief) + `Restaurant reviews.csv` (DS070); `student_details.txt` excluded from Canvas upload and `.gitignore`-protected.
- Appendices: Appendix A (`Analysis.R`), Appendix B (`git log --date=short --format="%H | %ad | %an | %s"`), and 3 key commits documented in Section 5.
