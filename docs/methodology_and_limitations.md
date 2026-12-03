# Methodology Notes and Study Limitations

## Dataset Context
Online restaurant reviews in DS070 are heavily skewed toward five-star ratings (139 of 148 eligible reviews, or 93.92% overall). Restricting the comparison to the overlapping calendar window (`2019-05-07` to `2019-05-23`) keeps both restaurants on the same time period and avoids seasonal bias.

## Limitations
- **Short overlapping window**: Only 17 calendar days overlap between `AB's - Absolute Barbecues` and `3B's - Buddies, Bar & Barbecue`, reducing 200 candidate rows to 150.
- **Unequal and small below-five-star counts**: Only 6 reviews for AB's (out of 88) and 3 reviews for 3B's (out of 60) are below five stars, giving low statistical power (95% exact odds-ratio CI: `[0.112, 3.543]`).
- **Binary rating grouping**: Grouping ratings into five-star versus below-five-star simplifies the proportion test but loses detail across 1-to-4-star ratings.
- **Shared-reviewer exclusion**: Excluding the 1 reviewer name present at both restaurants (2 rows removed, leaving 148) preserves independent samples, though matching relies on normalized display names.