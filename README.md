# HR Attrition Analytics

An end-to-end analysis of employee attrition for 1,470 employees, using **Excel, MySQL, Python and Power BI**. The project finds out who leaves, why, and which current employees are most at risk.

## Business Problem

Employee turnover is expensive. HR needs to know **which employees leave, what drives it, and where to act first.** This project answers three questions:

1. What is the overall attrition rate, and which groups are most affected?
2. What factors are linked to people leaving?
3. Which current employees are at the highest risk?

## Dataset

IBM HR Analytics Employee Attrition & Performance (public dataset on Kaggle): 1,470 employees, 35 columns, with `Attrition` (Yes/No) as the target. It is a sample dataset, not real company data.

## Tools Used

| Tool | How I used it |
|---|---|
| **Python** (Pandas, Matplotlib, Seaborn, SciPy) | Data cleaning, feature bands, EDA, chi-square test |
| **Excel** | Pivot tables and KPI formulas to cross-check results |
| **MySQL** | 8 analysis queries: GROUP BY, CASE WHEN, window functions, CTE |
| **Power BI** | Data model, DAX measures, 3-page interactive dashboard |

## Project Workflow

1. **Cleaned the data in Python.** Dropped constant columns, created an `AttritionFlag` (1/0), added readable labels, and built age, income and tenure bands.
2. **Explored it with Python and tested significance.** Compared attrition rates across groups, and used a chi-square test for overtime.
3. **Validated in Excel.** Built pivot tables and KPI formulas that matched the Python results.
4. **Analyzed in MySQL.** Wrote queries for KPIs, group comparisons, risk segmentation and rankings.
5. **Built the Power BI dashboard.** Created DAX measures and three pages: overview, drivers, and risk segments.

All four tools produced the same headline numbers (1,470 employees, 237 leavers, 16.12% attrition).

## Dashboard

### Page 1: Overview
![Overview](images/hr_dashboard_page01.png)

### Page 2: What drives attrition
![Drivers](images/hr_dashboard_page2.png)

### Page 3: Risk segments and recommendations
![Risk](images/hr_dashboard_page3.png)

## Key Findings

- **Overall attrition is 16.1%** (237 of 1,470 employees).
- **Overtime is the strongest driver.** Overtime workers leave at 30.5% vs 10.4% (about 3x), and the difference is statistically significant (chi-square, p < 0.001).
- **Sales has an overtime issue.** Sales employees with overtime leave at 37.5%, but without overtime only 13.8%.
- **Pay matters at the bottom.** Employees earning under 3K leave at 28.6% vs 8.9% for those earning 10K+.
- **The first two years are critical.** Employees with 0-2 years of tenure leave at 29.8% vs 8.1% for 10+ years. Ages 18-25 leave at 35.8%.
- **Role and working conditions matter.** Sales Representatives leave at 39.8%, employees with bad work-life balance at 31.3%, and frequent travellers at 24.9% vs 8.0% for non-travellers.
- **A simple risk rule separates employees well.** Overtime plus income under 3K gives a High Risk group that leaves at **56.1%**, vs 19.2% for Medium and 7.9% for Low. 50 current employees fall in the High Risk group, mostly Research Scientists.

## Recommendations

| Priority | Action | Evidence |
|---|---|---|
| 1 | Set overtime limits and review workloads, starting with Sales | 30.5% vs 10.4%; Sales + overtime 37.5% |
| 2 | Review pay for the under-3K band | 28.6% vs 8.9% |
| 3 | Launch a first-year onboarding and mentoring program | 29.8% leave within 2 years |
| 4 | Redesign the Sales Representative role | 39.8% attrition |
| 5 | Hold monthly check-ins with current High Risk employees | 50 current employees flagged |

## Limitations

- The results show **association, not proven cause.**
- Some groups are small (for example, 83 Sales Representatives), so their rates are less stable.
- Age, pay and tenure overlap, so their effects should not be added together.
- The risk rule was built and checked on the same data. It describes this dataset and has not been tested as a predictive model.

## Repository Structure

```
hr-attrition-analytics/
├── data/
│   ├── raw/        # original Kaggle CSV (untouched)
│   └── cleaned/    # cleaned CSV used by SQL and Power BI
├── python/         # cleaning and EDA notebook
├── excel/          # pivot tables and KPI sheet
├── sql/            # MySQL queries
├── powerbi/        # .pbix dashboard file
├── images/         # screenshots and charts
└── README.md
```

## How to Run

1. Clone the repo: `git clone https://github.com/YOUR-USERNAME/hr-attrition-analytics.git`
2. Install the libraries: `pip install pandas matplotlib seaborn scipy jupyter`
3. Run the notebook in `python/` to recreate `data/cleaned/hr_cleaned.csv`.
4. Import the cleaned CSV into MySQL as a table named `hr`, then run `sql/01_hr_queries.sql`.
5. Open `powerbi/hr_attrition_dashboard.pbix` in Power BI Desktop.

## Author

**Akash R** | [LinkedIn] www.linkedin.com/in/r-akash-ragavendra | [GitHub](https://github.com/Akash052004)