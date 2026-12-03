# Group 22 — Restaurant Reviews Analysis (DS070)

Repository for the 7COM1079 Group Project (Group 22), comparing five-star review proportions between **AB's - Absolute Barbecues** and **3B's - Buddies, Bar & Barbecue** using dataset DS070 (`Restaurant reviews.csv`).

## Dataset
- Kaggle source: https://www.kaggle.com/datasets/joebeachcapital/restaurant-reviews

## Running the Analysis
From the repository folder with `Restaurant reviews.csv` in the parent directory:

```powershell
Rscript .\Analysis.R "..\Restaurant reviews.csv" ".\analysis_output"
```

## Outputs (`analysis_output/`)
- `sample_flow.csv`: Row counts across each cleaning stage (`10,000` -> `200` -> `150` -> `148`).
- `review_counts.csv`: 2x2 contingency counts and five-star proportions (`82/88` = 93.18% for AB's; `57/60` = 95.00% for 3B's).
- `test_summary.csv`: Two-sided Fisher's exact test summary (`p = 0.7392`, odds ratio `0.7208`, 95% CI `[0.112, 3.543]`, `min_expected = 3.649`).
- `five_star_proportions.pdf`: Bar chart comparing five-star review percentages across both restaurants.

## Summary of Findings
Over the overlapping window (`2019-05-07` to `2019-05-23`), the difference in five-star proportions (`-1.82` percentage points) is not statistically significant at $\alpha = 0.05$ ($p = 0.7392$, fail to reject $H_0$).

## Group Members
- Md Rezone Ahmed (`rezone25039120`)
- Shakib Hossain (`shakib-cs`)
- MD Fahminul Islam Fahim (`Fahminul1`)
- Iqbal Hossain (`Iqbal156`)
- Syed Minhaj Ahmad (`minhaj25047617`)