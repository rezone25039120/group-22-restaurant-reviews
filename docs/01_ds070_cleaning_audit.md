# DS070 Import and Cleaning Audit

## Source and Scope
- Input file: `Restaurant reviews.csv` (10,000 rows, read with `UTF-8-BOM` encoding and `colClasses = "character"`).
- Selected venues: `AB's - Absolute Barbecues` and `3B's - Buddies, Bar & Barbecue` (200 candidate rows total).

## Cleaning Rules (`Analysis.R`)
1. **Timestamp parsing**: Parsed `Time` with `%m/%d/%Y %H:%M` in UTC (`200` valid timestamps).
2. **Overlapping date window**: Restricted to calendar days present for both restaurants before rating cleanup: `2019-05-07` to `2019-05-23` inclusive (`150` rows; `50` rows outside the overlap excluded).
3. **Deduplication and rating validation**: Removed exact duplicate rows (`150` distinct rows), parsed `Rating` as numeric, and kept finite values in `[1, 5]` (`150` valid ratings).
4. **Reviewer normalization**: Trimmed whitespace, collapsed internal spaces, and lowercased `Reviewer` (`150` named reviewers).
5. **Within- and cross-restaurant deduplication**: Sorted descending by timestamp and kept the most recent review per reviewer per venue (`150` rows). Identified `1` reviewer handle appearing at both venues (`shared_names = 1`) and excluded both of their records so the two groups remain independent (`148` final eligible rows).

## Sample Flow Counts (`sample_flow.csv`)
| Stage | Rows |
| --- | ---: |
| CSV rows | 10,000 |
| Candidate restaurant rows | 200 |
| Valid timestamps | 200 |
| Overlapping days | 150 |
| Distinct rows | 150 |
| Valid ratings | 150 |
| Named reviewers | 150 |
| One per name per restaurant | 150 |
| Unique names across both restaurants | 148 |
