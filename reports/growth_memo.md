# PesaPap Growth Analytics — Growth Memo

## Result

The analysis covered 3,000 registered users and 12,000 generated transactions. After checking transaction dates against customer signup dates, 8,263 transactions were considered chronologically valid.

The valid transactions generated **KES 10,956,778** in revenue, with an average transaction value of **KES 1,326**. Of the 3,000 registered users, 2,716 had at least one valid transaction, giving an activation rate of **90.53%**.

RFM segmentation identified 814 Loyal Customers contributing 44.33% of customer transaction value. The 544 At Risk customers contributed 27.36%, making them an important retention segment.

The onboarding experiment showed a **13.81% conversion rate for Group B**, compared with **10.46% for Group A**. This represents a 3.34 percentage-point improvement and a 31.96% relative lift. The chi-square test returned a p-value of 0.01, and the 95% confidence interval for the conversion difference was 1.01 to 5.67 percentage points.

## Impact

The experiment provides statistically significant evidence that the simplified sign-up experience improved conversion in the generated dataset.

The RFM results also show that Loyal Customers contribute a substantial share of transaction value, while At Risk customers represent an opportunity for targeted retention activity.

The cohort analysis provides a view of customer retention across signup months. However, January and June are partial observation months, and future periods are incomplete.

## Recommendation

PesaPap should consider a controlled rollout of the simplified sign-up experience, monitoring conversion rates before expanding it more widely.

The business should also investigate why customers become At Risk and develop appropriate engagement strategies to encourage continued transactions. Loyal Customers should be monitored as an important contributor to transaction value.

Continue monitoring activation, monthly revenue, average transaction value, and cohort retention to assess whether improvements are sustained.

## Caveats

- The dataset is generated for learning and analysis, not actual PesaPap customer records.
- A total of 3,737 transactions (31.14% of the generated transactions) were dated before the associated user signup dates. These were excluded from chronology-sensitive customer analyses rather than silently corrected.
- RFM analysis excludes 284 registered users who had no valid transactions.
- January and June are partial observation months. June data ends on 13 June 2026; incomplete cohort periods must not be interpreted as zero retention.
- The experiment findings should be validated using real customer data and monitored for longer-term retention and business costs before making a full rollout decision.