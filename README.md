# PesaPap Growth Analytics

## Project Overview

This project analyses generated Kenyan fintech data for PesaPap to understand customer growth, transaction performance, customer retention, and onboarding conversion.

The analysis uses Python, pandas, SQLite, SQL, and statistical testing to produce business recommendations.

**Note:** This is an educational project using generated data. It is not an official PesaPap or Microsoft product.

## Dataset and Tables

The project uses three generated CSV datasets:

| Table | Description | Primary Key | Foreign Key |
|---|---|---|---|
| users | Customer registration and acquisition information | user_id | None |
| transactions | Customer transaction records | txn_id | user_id references users.user_id |
| experiment | A/B onboarding experiment assignments and conversion outcomes | user_id | user_id references users.user_id |

The SQLite database `pesapap.db` is created from these CSV files when the notebook is executed.

## Project Files

- `generate_data.py` — generates the datasets using the supplied project generator and seed 77.
- `users.csv` — generated customer records.
- `transactions.csv` — generated transaction records.
- `experiment.csv` — generated experiment assignments and outcomes.
- `sql/queries.sql` — SQL validation and business analysis queries.
- `pesapap_analysis.ipynb` — data preparation, SQL execution, KPIs, RFM segmentation, cohort retention, and A/B experiment analysis.
- `reports/growth_memo.md` — business findings and recommendations.
- `requirements.txt` — required Python libraries.

## How to Run

1. Clone or download this repository.
2. Open a terminal in the project folder.
3. Install the required libraries:

   ```bash
   pip install -r requirements.txt
   ```

4. Generate the datasets:

   ```bash
   python generate_data.py
   ```

5. Open `pesapap_analysis.ipynb` in Jupyter Notebook or VS Code.
6. Select a Python kernel and run the notebook cells from top to bottom.

The notebook creates the SQLite database and executes the SQL analysis.

## Headline Findings

- 3,000 registered users and 12,000 generated transactions.
- 2,716 customers had at least one chronology-valid transaction.
- Valid transaction revenue: **KES 10,956,778**.
- Average transaction value: **KES 1,326**.
- Activation rate: **90.53%**.
- Loyal Customers contributed **44.33%** of RFM customer transaction value.
- The simplified onboarding group achieved a **13.81% conversion rate**, compared with **10.46%** for the control group.
- The experiment showed a statistically significant conversion difference (chi-square p-value = 0.01).

## Data Quality and Limitations

The validation identified 3,737 transactions dated before the associated customer signup dates. These records were excluded from chronology-sensitive analyses.

January and June are partial observation months in the cohort analysis. Future incomplete periods are not treated as zero retention.

The results are based on generated educational data and should not be interpreted as actual business performance.

## Recommended Business Action

Consider a controlled rollout of the simplified onboarding experience, while monitoring conversion, activation, customer retention, and transaction performance over time.
