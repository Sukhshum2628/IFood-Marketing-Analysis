# Data Cleaning & Analytical Judgment Log

**Dataset:** `data/ifood_raw.csv`  
**Initial row count:** 2,240  
**Final row count:** 2,208 (32 rows removed, 3 rows recoded)

---

## Cleaning Decisions

### 1. Missing `Income`
- **Issue:** 24 rows have `NULL` / missing `Income`.
- **Decision:** Drop all 24 rows.
- **Rows affected:** 24
- **Reason:** Income is a core segmentation variable (income quartiles), and dropping ~1.1% of rows avoids distorting quartile boundaries with imputed values.

### 2. Extreme `Income` Outlier (`666,666`)
- **Issue:** 1 row (`ID 9432`) has `Income = 666,666`, whereas the next highest income in the dataset is `162,397`.
- **Decision:** Drop this 1 row.
- **Rows affected:** 1
- **Reason:** Discontinuous outlier with a repeating-digit pattern consistent with a data-entry or placeholder value rather than a genuine customer income.

### 3. Implausible `Year_Birth` (`<= 1930`)
- **Issue:** 3 rows (`IDs 7829, 11004, 1150`) have `Year_Birth` values of `1900`, `1893`, and `1899` (ages 114–121 in 2014).
- **Decision:** Drop all 3 rows.
- **Rows affected:** 3
- **Reason:** Implausible customer ages (114+ years) likely caused by data-entry errors or default birth-year placeholders.

### 4. `Marital_Status` Category Cleanup
- **Issue:** `Marital_Status` contains non-standard labels: `Alone` (3 rows), `Absurd` (2 rows), and `YOLO` (2 rows).
- **Decision:** Map `Alone` → `Single` (3 rows); drop `Absurd` and `YOLO` (4 rows).
- **Rows affected:** 7 total (3 recoded, 4 dropped)
- **Reason:** `Alone` is semantically equivalent to `Single`, whereas `Absurd` and `YOLO` are not interpretable marital status categories and are too small to analyze.

---

## Analytical & Segmentation Judgment Calls

### 5. Age Band Bins
- **Issue:** The brief requires age bands from `Year_Birth` using the latest `Dt_Customer` year (`2014`) as reference, without specifying exact bin edges.
- **Decision:** Use 5 bands: `<30`, `30-39`, `40-49`, `50-59`, `60+`.
- **Rows affected:** All 2,208 cleaned rows
- **Reason:** Standard 10-year demographic brackets align with typical marketing age cohorts while keeping sample sizes balanced.

### 6. Customer Tenure Bins
- **Issue:** The brief requires customer tenure segments from `Dt_Customer` without specifying bin granularity.
- **Decision:** Bin by enrollment year (`2012`, `2013`, `2014`).
- **Rows affected:** All 2,208 cleaned rows
- **Reason:** `Dt_Customer` only spans mid-2012 (`2012-07-30`) to mid-2014 (`2014-06-29`), so finer-grained duration bins would capture noise rather than meaningful tenure signal.

### 7. "Converted in More Than One Campaign" Definition
- **Issue:** The brief asks for the count of customers who converted in more than one campaign, without explicitly stating whether `Response` (campaign 6) is included alongside `AcceptedCmp1–5`.
- **Decision:** Count conversions across **all six** campaign indicators (`AcceptedCmp1 + AcceptedCmp2 + AcceptedCmp3 + AcceptedCmp4 + AcceptedCmp5 + Response >= 2`).
- **Rows affected:** All 2,208 cleaned rows
- **Reason:** The brief explicitly defines `Response` as campaign 6 rather than a separate category, so all six campaigns should be treated consistently.
