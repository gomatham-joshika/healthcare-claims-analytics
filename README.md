# healthcare-claims-analytics
Full-stack healthcare claims denial &amp; revenue leakage analysis using Python, SQL, Excel, and Power BI
# Healthcare Claims Denial & Revenue Leakage Analytics

## Overview
Analyzed 120,000 healthcare insurance claims (worth $266.8M total billed) to identify the root causes of claim denials and quantify revenue leakage. Built a full-stack analytics pipeline using Python, SQL, Excel, and Power BI.

## Key Findings
- **28.05% denial rate**, resulting in **$74.1M in leaked revenue**
- **Documentation completeness is the strongest predictor of denial**: claims with completeness score below 0.5 are denied **100% of the time**, accounting for **$42.7M (58%)** of all leakage
- **Missing prior authorization** triples the denial rate (70.88% vs 21.17% when obtained), causing **$19.7M** in avoidable denials
- **Orthopedic Surgery** has the highest dollar-value leakage (**$23.4M**) despite average denial rates — driven by high per-claim value, not volume
- Top denial categories by revenue impact: Medical Necessity ($20.7M), Coding Errors ($16.3M), Missing Prior Auth ($13.8M)

## Tools Used
- **Python** (Pandas, Scikit-learn) — data cleaning, exploratory analysis
- **SQL** — business-question queries (denial rates by specialty, payer, category)
- **Excel** — stakeholder summary report
- **Power BI** — 3-page interactive dashboard

## Dashboard Pages
1. **Executive Overview** — KPIs, claims by outcome, revenue trend
2. **Denial Analysis** — denials by payer/specialty, denial category breakdown, prior auth impact
3. **Revenue Leakage** — leakage by specialty, documentation completeness impact, top denied claims

## Files
- `healthcare_claims_analysis.ipynb` — Python analysis notebook
- `sql_analysis.sql` — SQL queries used for business analysis
- `Claims_Denial_Summary.xlsx` — Excel summary report
- `Healthcare_Claims_Dashboard.pbix` — Power BI dashboard file
- Dashboard screenshots (page1, page2, page3)

## Dashboard Screenshots

![Executive Overview](page1_executive_overview.png)
![Denial Analysis](page2_denial_analysis.png)
![Revenue Leakage](page3_revenue_leakage.png)
