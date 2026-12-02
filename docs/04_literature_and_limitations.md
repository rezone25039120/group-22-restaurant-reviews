# Literature Context and Study Limitations

## Context
- Online restaurant ratings in DS070 exhibit strong positive skew (139 of 148 eligible reviews are five-star, 93.92% overall), consistent with published findings on J-shaped distributions in user-generated restaurant and hospitality reviews.
- Comparing two competing barbecue venues within an identical calendar window controls for short-term seasonal or platform-wide shifts.

## Study Limitations
1. **Short observation window**: Restricting to overlapping calendar days yields a 17-day window (`2019-05-07` to `2019-05-23`), excluding 50 of the 200 candidate rows.
2. **Small below-five-star counts**: Only `6` (AB's) and `3` (3B's) reviews are below five stars (`9` total), giving low statistical power to detect small differences (reflected in the wide 95% odds-ratio CI `[0.112, 3.543]`).
3. **Binary dichotomization**: Grouping ratings into `Five star` vs `Below five stars` discards granularity among 1-to-4-star ratings.
4. **Cross-restaurant exclusion and handle matching**: Removing the `1` reviewer handle present at both restaurants (`2` rows) preserves independence, while relying on normalized display names assumes handles uniquely identify reviewers.
