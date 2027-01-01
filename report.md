# iFood Marketing Campaign Analysis Report

## Summary

1. **Stop blanket "contact everyone" campaigns:** Campaign 6 achieved more than double the conversion rate of any previous campaign (**14.99%** vs. **1.36%–7.43%**), yet contacting all **2,208** customers still produced a net loss of **-\$2,983** (-\$3 per contact vs. \$11 revenue per conversion). A high conversion rate alone does not justify contacting the entire customer base.
2. **Use segment-based targeting as the primary lever for the next campaign:** Contacting only the deduplicated union of the **9 high-performing segments** (**1,637** customers) would have retained **301 of the 331** original conversions (**90.9%**) while cutting the net loss by **46%** (from **-\$2,983** to **-\$1,600**).
3. **Prioritize top-quartile income (`Q4`) if a single targeting criterion is needed:** Customers in the highest income quartile (`income_quartile = Q4`, **n = 551**) converted at **26.86%** compared to **11.04%** for the rest of the customer base ($p = 3.88 \times 10^{-19}$), making it the strongest, least statistically fragile single-variable signal in the dataset.

---

## Campaign Comparison

Across the **2,208** cleaned customer records, **235 customers (10.64%)** converted in two or more campaigns (counting all six campaigns). Comparing conversion rates with 95% Wilson score confidence intervals reveals three distinct tiers:

- **Top tier:** **Campaign 6** (**14.99%**, 331 conversions, 95% CI [13.56%, 16.54%]) is clearly distinguishable from every other campaign.
- **Middle tier:** **Campaign 4** (7.43%, CI [6.41%, 8.60%]), **Campaign 3** (7.38%, CI [6.36%, 8.55%]), **Campaign 5** (7.25%, CI [6.24%, 8.40%]), and **Campaign 1** (6.39%, CI [5.44%, 7.48%]) all have overlapping 95% confidence intervals across every pair. There is **no strong evidence that these four campaigns differ** from one another.
- **Bottom tier:** **Campaign 2** (**1.36%**, 30 conversions, 95% CI [0.95%, 1.93%]) is clearly the weakest campaign, with a confidence interval well below all others.

![Campaign Conversion Rates](figures/chart1_campaign_conversion_rates.png)

Across all six campaigns, customers who converted consistently spent more over the prior two years than non-converters:
- **Campaign 1:** \$1,486.25 (converters) vs. \$546.92 (non-converters)
- **Campaign 2:** \$1,307.67 vs. \$597.25
- **Campaign 3:** \$720.54 vs. \$597.85
- **Campaign 4:** \$1,137.56 vs. \$564.33
- **Campaign 5:** \$1,617.46 vs. \$527.95
- **Campaign 6:** \$986.66 vs. \$539.94

![Average Total Spend by Campaign](figures/chart3_spend_converters_vs_non.png)

---

## High-Performing Segments

Out of **32** segment values tested against the rest of the customer base in Campaign 6, **9** met both qualification rules (sample size $\ge 50$ and chi-square $p < 0.05$ with a conversion rate strictly higher than the remaining customers):

| Segment | Size | Campaign 6 Conv. Rate | Rest Rate | Chi-Square p-value |
|---|---:|---:|---:|---:|
| `combo_segment = Q4_0` | 383 | 33.68% | 11.07% | $4.48 \times 10^{-29}$ |
| `income_quartile = Q4` | 551 | 26.86% | 11.04% | $3.88 \times 10^{-19}$ |
| `tenure_year = 2012` | 487 | 26.69% | 11.68% | $4.56 \times 10^{-16}$ |
| `children_flag = 0` | 630 | 26.51% | 10.39% | $1.86 \times 10^{-21}$ |
| `combo_segment = Q2_0` *(fragile)* | 50 | 26.00% | 14.74% | $0.0449$ |
| `marital_status = Widow` *(fragile)* | 76 | 23.68% | 14.68% | $0.0458$ |
| `marital_status = Single` | 473 | 22.62% | 12.91% | $2.32 \times 10^{-7}$ |
| `education = PhD` | 478 | 20.92% | 13.35% | $5.57 \times 10^{-5}$ |
| `marital_status = Divorced` | 231 | 20.78% | 14.31% | $0.0122$ |

**Important caveats:**
- **Statistical fragility:** `marital_status = Widow` ($p = 0.0458, n = 76$) and `combo_segment = Q2_0` ($p = 0.0449, n = 50$) are the most statistically fragile of the 9 qualifying segments and should be treated as lower-confidence given the number of tests run.
- **Segment overlap:** These segments are **not independent or additive** customer groups. For example, `combo_segment = Q4_0` is a subset of both `income_quartile = Q4` and `children_flag = 0`.

![High-Performing Segment Conversion Rates](figures/chart2_segment_conversion_rates.png)

---

## Targeting Scenario & Profit

| Scenario | Customers Contacted | Expected Conversions | Conversion Rate | Profit |
|---|---:|---:|---:|---:|
| **All Customers (Actual Campaign 6)** | 2,208 | 331 | 14.99% | **-\$2,983** |
| **Targeted High-Performing Segments (Union)** | 1,637 | 301 | 18.39% | **-\$1,600** |

Targeting the deduplicated union of the 9 high-performing segments reduces contacts by **571 customers (-25.9%)** while retaining **301 of 331 conversions (90.9%)**, cutting the campaign loss by **46%** (from **-\$2,983** to **-\$1,600**). However, **both scenarios still show a net loss** — the key finding is **loss reduction**, not profitability achieved.

![Profit Comparison](figures/chart4_profit_comparison.png)

---

## Limitations

- **Historical, observational data:** Segments that converted well in Campaign 6 are not guaranteed to convert similarly in a future, different campaign.
- **Conservative CI-overlap heuristic:** The CI-overlap method used to compare campaigns is a conservative heuristic rather than a formal hypothesis test, and may fail to flag some real differences.
- **Multiple comparisons:** 32 segment-level significance tests were run without a multiple-comparisons correction; approximately **1.6 false positives** would be expected by chance alone at $\alpha = 0.05$.
- **Overlapping segments:** Segments are not mutually exclusive; targeting and profit figures use a deduplicated union, so individual segment-level rates should not be read as independent, additive opportunities.
- **Constant cost and revenue assumptions:** `Z_CostContact` (\$3) and `Z_Revenue` (\$11) are assumed constant per the provided data; real-world costs (e.g., per-channel contact costs) may vary.
