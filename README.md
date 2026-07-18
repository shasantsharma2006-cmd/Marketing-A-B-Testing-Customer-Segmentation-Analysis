# Marketing Campaign Analytics & A/B Testing: An End-to-End SQL, Python & Power BI Project

An end-to-end customer analytics project built on a 2,213-row retail marketing dataset, covering the full pipeline a real analytics team would run: raw data cleaning, relational data modeling, exploratory analysis, statistically rigorous hypothesis testing, Bonferroni-corrected A/B testing across historical marketing campaigns, and a two-page interactive Power BI dashboard.

Most portfolio projects stop at "a few SQL queries and a chart." This one goes further: every business claim in this README is backed by a statistical test with a reported p-value and effect size — not just an eyeballed trend line — and every insight is traced from raw, messy source data through to a stakeholder-facing dashboard.

---

## 🎯 Project Motivation

Marketing teams routinely ask questions like *"which customers should we target?"* or *"did this campaign actually work?"* — but it's easy to answer those questions with charts that look convincing without ever confirming the pattern is statistically real, or large enough to matter. This project was built to practice doing both: finding the pattern **and** proving it, then packaging the result for a non-technical audience.

---

## 🧱 Tech Stack

| Layer | Tools |
|---|---|
| Database & Cleaning | MySQL, MySQL Workbench |
| Data Modeling | SQL (Star Schema — dimension & fact views) |
| Analysis & Statistics | Python (pandas, numpy, scipy, statsmodels) |
| Visualization (EDA) | matplotlib, seaborn |
| BI Dashboard | Power BI Desktop (DAX measures) |
| Notebooks | Jupyter |

---

## 📁 Repository Structure

```
├── SQL/
│   ├── cleaning.sql                # Table creation, null/outlier checks, data cleanup
│   ├── feature.sql                 # Feature engineering + star schema views
│   └── Business_queries.sql        # Business-question SQL queries
│
├── Python/
│   ├── EDA.ipynb                   # Exploratory data analysis
│   ├── stats_AB.ipynb              # Hypothesis testing + A/B testing
│   ├── customer_analytics_base.csv # Cleaned, feature-engineered dataset
│   ├── statistical_summary.csv     # Output: hypothesis test results
│   └── AB_Test_summary.csv         # Output: pairwise campaign A/B test results
│
├── Power BI/
│   └── marketing_campaign.pbix     # Power BI dashboard
│
├── Dataset/
│   └── marketing_campaign.csv      # Original raw dataset
│
└── README.md
```

---

## 🗂️ About the Dataset

The raw dataset contains 2,240 customer records from a retail marketing campaign (2,213 after cleaning), spanning:

- **Demographics**: birth year, education, marital status, income, household composition
- **Purchase history**: amount spent across 6 product categories (wine, fruits, meat, fish, sweets, gold) over the last 2 years
- **Purchase channels**: web, catalog, store, and deals-driven purchases, plus web visit frequency
- **Campaign history**: acceptance/rejection of 5 prior marketing campaigns, plus the most recent ("Response")
- **Customer profile at a glance** (post-cleaning): average income ≈ $52,237 (range $1,730–$666,666), average age ≈ 45 (range 18–74), and a customer base that's predominantly married or partnered (65% Married/Together)

---

## 🔄 Project Workflow

### 1. Data Quality Assessment (SQL)
- Null value checks across all 27 raw columns
- Invalid category detection (malformed `Education` values like `'2n Cycle'`, and nonsensical `Marital_Status` entries such as `'Yolo'` and `'Absurd'`)
- Outlier removal — 3 customers with implausible birth years (1893, 1899, 1900) were dropped
- Data type correction — `Dt_Customer` converted from string to a proper `DATE` type
- Redundant column removal (`Z_CostContact`, `Z_Revenue` — constants with no analytical value)

### 2. Data Modeling (SQL)
Rather than analyzing the flat raw table directly, the data was engineered and remodeled into a **star schema** for clean, reusable reporting:

- **New engineered features**: `Age`, `Total_Spending`, `Total_Purchases`, `Total_Children`, `Total_Campaigns_Accepted`, `Customer_Tenure_Days`, and a bucketed `Income_Group` (Low / Mid / High)
- **`Dim_Customer`** — one row per customer, with demographic and engagement attributes
- **`Fact_Sales`** — spend unpivoted by product category (long format, one row per customer × category)
- **`Fact_Campaign`** — campaign acceptance unpivoted by campaign ID
- **`Fact_Channel`** — purchase volume unpivoted by channel

This structure mirrors how a real BI/data warehouse team would model the same data, and made every downstream query (SQL, Python, and Power BI) simpler to write and faster to reason about.

### 3. Analytical Layer (SQL)
A library of reusable business-question queries was built on top of the star schema, including: which income group spends and purchases the most, campaign-by-campaign acceptance rates, revenue by product category, purchase volume by channel, and spending patterns by education, marital status, and family size.

### 4. Exploratory Data Analysis (Python)
Using pandas, seaborn, and matplotlib, the cleaned dataset was explored for distribution shape, outliers, and relationships — including a correlation heatmap across numeric features, spending distributions by education and income group, and a custom **Pareto analysis** ranking customers by spend to quantify concentration.

### 5. Statistical Validation (Python)
Every notable pattern found in EDA was run through a formal hypothesis test before being treated as a real finding:

- **Independent-samples t-test** — do campaign responders spend differently than non-responders?
- **One-way ANOVA + Tukey HSD post-hoc test** — does spending differ significantly across all three income groups, and which specific pairs differ?
- **Chi-square test of independence + Cramér's V** — is campaign response associated with income group, and how strong is that association?
- **Pearson & Spearman correlation** — how strongly (and how linearly) does income relate to spending?
- **Confidence intervals** — 95% CIs for mean spending (t-distribution) and campaign acceptance rate (Wilson score interval, more reliable than the normal approximation for a proportion this far from 50%)

### 6. A/B Testing Across Historical Campaigns
The five prior campaigns (`AcceptedCmp1`–`AcceptedCmp5`) were compared pairwise using two-proportion z-tests, with a **Bonferroni correction** applied across all 10 pairwise comparisons to control the family-wise error rate (since testing 10 pairs at an uncorrected α = 0.05 would inflate the chance of a false positive to roughly 40%).

### 7. Power BI Dashboard
A two-page interactive dashboard translates the statistical findings into a stakeholder-facing tool:

- **Executive Summary** — KPI cards for Total Revenue, Revenue per Customer, Average Order Value, and Campaign Acceptance Rate, alongside revenue-by-product, purchases-by-channel, and acceptance-rate-by-campaign visuals
- **Customer & Campaign Insights** — income/education/marital segmentation tables, a High Income Revenue Share KPI, and a custom Pareto chart (cumulative spend % vs. spend rank) with an 80% threshold line built from custom DAX measures

---

## 📊 Key Findings

| Finding | Detail |
|---|---|
| **Revenue concentration** | The top 25.7% of customers (High income group) generate **57.2%** of total revenue — a meaningfully concentrated customer base, not an evenly spread one |
| **Pareto threshold** | 37.7% of customers account for 80% of total spending |
| **Responder spend gap** | Campaign responders spend **$986** on average vs. **$540** for non-responders — a statistically significant and practically large difference (t = 10.76, p < 0.001, Cohen's d = 0.77) |
| **Income → Spending** | Income group is a strong driver of spending (ANOVA F = 1685.7, p < 0.001); Tukey HSD confirms **every** pairwise income group comparison is significant, with High-income customers spending roughly $1,273 more on average than Low-income customers |
| **Income → Response** | Income group is significantly associated with campaign response (χ² = 82.6, p < 0.001), with a moderate effect size (Cramér's V = 0.19) — High-income customers respond at roughly 2–3x the rate of Low/Mid-income customers |
| **Income ↔ Spending correlation** | Pearson r = 0.668, but Spearman r = 0.852 — the much stronger rank correlation confirms the relationship is real but non-linear, consistent with spending being right-skewed |
| **Mean spend (95% CI)** | $607.02, CI: ($581.91, $632.14) |
| **Acceptance rate (95% CI)** | 15.05%, CI: (13.62%, 16.60%) — useful for setting realistic expectations before launching a new campaign |
| **Top product category** | Wine generated the most revenue of any category — nearly 2x the next-highest category (Meat) |
| **A/B test across 5 campaigns** | After Bonferroni correction, only **Campaign 2** was significantly different from every other campaign (all 4 comparisons involving Campaign 2 were significant, p < 0.001); the remaining 6 pairwise comparisons among the other four campaigns were **not** statistically significant — meaning most of the historical campaigns performed comparably, and apparent differences between them were within the range of chance |

---

## 💡 Business Takeaways

- **Prioritize retention over broad acquisition** for the High income segment — with just over a quarter of the customer base driving more than half of revenue, losing even a small number of these customers would have an outsized revenue impact.
- **Target future campaigns using income and prior response**, not just demographics broadly — both were shown to be statistically meaningful predictors of response, not just visually suggestive ones.
- **Don't over-interpret small differences between campaign performance** — before concluding one past campaign "worked better" than another, this project's A/B test shows that most of those differences aren't statistically distinguishable from noise once you correct for running multiple comparisons.

---

## 🖼️ Dashboard Preview

*(Add screenshots of the Power BI Executive Summary and Customer & Campaign Insights pages here)*

---

## 🚀 Reproducing This Project

1. Run `SQL/cleaning.sql` and `SQL/feature.sql` in MySQL to build and clean the database, then create the star-schema views (using the raw file in `Dataset/`).
2. Run `SQL/Business_queries.sql` for direct SQL business answers.
3. Open `Python/EDA.ipynb` to explore the cleaned dataset (`Python/customer_analytics_base.csv`).
4. Open `Python/stats_AB.ipynb` to reproduce all hypothesis tests and the A/B testing results (`Python/statistical_summary.csv`, `Python/AB_Test_summary.csv`).
5. Open `Power BI/marketing_campaign.pbix` in Power BI Desktop to explore the interactive dashboard.

---

## 🧠 Skills Demonstrated

`SQL` · `Data Cleaning` · `Relational Data Modeling (Star Schema)` · `Python (pandas, numpy)` · `Exploratory Data Analysis` · `Hypothesis Testing` · `Effect Size Estimation` · `A/B Testing` · `Multiple Comparison Correction` · `Confidence Intervals` · `Power BI` · `DAX` · `Business Storytelling`

---

## 📬 Contact

*(Add your name, LinkedIn, and email here)*
