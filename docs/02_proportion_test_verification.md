# Proportion Test Verification

## Hypotheses
- **Null hypothesis ($H_0$)**: The proportion of five-star reviews is equal for `AB's - Absolute Barbecues` and `3B's - Buddies, Bar & Barbecue` during `2019-05-07` to `2019-05-23`.
- **Alternative hypothesis ($H_1$)**: The two restaurants have different five-star review proportions (two-sided test, $\alpha = 0.05$).

## Choice of Test and Assumptions
- Independent observations: Guaranteed by keeping at most one review per normalized reviewer handle and excluding the `1` reviewer who appeared at both restaurants (`N = 148`).
- Expected cell counts under $H_0$:
  - `AB's - Absolute Barbecues`: `82.649` (Five star), `5.351` (Below five stars)
  - `3B's - Buddies, Bar & Barbecue`: `56.351` (Five star), `3.649` (Below five stars)
- Because the minimum expected cell count is `3.649 < 5`, a normal-approximation chi-square / z-test is not appropriate; **Fisher's exact test** (`fisher.test(counts, alternative = "two.sided", conf.level = 0.95)`) is used instead.

## Test Results (`test_summary.csv` and `Rscript.log`)
- **Difference in proportions (AB's minus 3B's)**: `-1.82` percentage points (`93.18%` vs `95.00%`).
- **Two-sided p-value**: `0.7392` (`0.7392398`).
- **Sample odds ratio**: `0.7208` (`95%` exact confidence interval: `[0.112, 3.543]`).
- **Decision at $\alpha = 0.05$**: Fail to reject $H_0$. There is no statistically significant evidence of a difference in five-star review proportions between the two restaurants.
