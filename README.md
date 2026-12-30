
# Customer & Product Intelligence | Sales and Revenue Analysis

**Business Domain:** Sales & Revenue Operations 
**Tools:** PostgreSQL, pgAdmin 4, Excel  
**Project Type:** Extended Guided Project
**Status:** Exploratory analysis complete; advanced analysis planned

## Executive Summary

This exploratory data analysis (EDA) assesses customer purchasing behavior, geographic performance and product-level revenue to identify opportunities for revenue growth and inform future commercial decisions.

The business generated **$29.36 million in recorded sales** across 27,659 orders from 18,484 customers. The analysis revealed two notable patterns: Australia generated nearly as much revenue as the United States with 52% fewer customers, and bicycles accounted for 96.46% of total revenue. Five Mountain-200 product variants alone contributed 22.73% of total revenue.

The EDA identified three strategic opportunities for future analysis: 

1. **Customer and market development:** Identify the purchasing behaviors that contribute to higher revenue per customer in Australia and assess their relevance to other markets.
2. **Product portfolio performance:** Evaluate revenue concentration, product demand and sales trends across categories, subcategories and markets.
3. **Revenue growth opportunities:** Explore pricing, cross-selling and product bundling opportunities using observed purchasing patterns.

## Business Context & Objective
The business maintains customer, product and sales data across three relational tables. The objective is to establish a reliable baseline of commercial performance and identify where deeper analysis could support decisions about customer development, product promotion and revenue diversification.

The project moves beyond a guided SQL exercise by combining data validation, independent KPI development, exploratory analysis and strategic interpretation.

## Business Questions

- Which geographic markets contribute the most revenue, and how does purchasing behavior differ across markets?
- Which product categories, subcategories and individual products drive revenue and sales volume?
- How concentrated is revenue across the product portfolio?
- How do customer purchase frequency and cumulative spending differ?
- Which findings warrant further analysis to support revenue growth?

## Data & Methodology

### Data Source

The analysis uses three Gold-layer CSV datasets from [Data with Baraa's SQL Data Analytics Project](https://github.com/DataWithBaraa/sql-data-analytics-project), organized in a star schema.

| Table | Records | Description |
| :--- | ---: | :--- |
| `gold.dim_customers` | 18,484 | Customer identifiers and demographic attributes |
| `gold.dim_products` | 295 | Product identifiers, categories, cost and start dates |
| `gold.fact_sales` | 60,398 | Order line items, dates, quantities, prices and sales amounts |

Recorded order dates span **December 29, 2010, through January 28, 2014**. The data contains 27,659 distinct orders and 130 product keys associated with positive-quantity sales. Six countries are identified; some customer records have an unspecified country.

### Data Validation & Preparation

The CSV files were imported into PostgreSQL, where validation assessed record counts, key uniqueness, completeness, referential integrity, text formatting and the consistency of numerical values, dates and sales calculations.

Initial validation found no duplicate dimension keys, unmatched customer or product keys, or missing sales amounts, quantities or prices. Missing demographic information and categorical placeholders were identified and documented separately.

- Categorical NULLs, blank values and confirmed `n/a` placeholders are classified as **Unspecified** where appropriate in analytical outputs. The original tables are preserved.
- The 19 sales records without order dates (0.03%) are retained for non-temporal analysis and excluded from analyses requiring order dates.
- Missing birthdates are excluded from age-based analyses only; missing gender and country attributes do not exclude otherwise valid sales records.

### Analytical Approach

| Technique | Purpose |
| :--- | :--- |
| Data validation and profiling | Assess data quality, distinct values, date ranges and numerical distributions |
| Measure exploration | Define baseline financial, customer and sales KPIs |
| Magnitude analysis | Compare revenue, customers, orders and quantities across markets and product dimensions |
| Ranking analysis | Identify high- and low-performing products and customers using SQL window functions |
| Strategic interpretation | Translate quantitative findings into business implications and follow-up questions |

SQL scripts document the analytical logic, and an Excel workbook captures the results, data quality decisions and strategic opportunities.

**Business Performance**
| Metric| Value | 
| :--- | :--- | 
| Total revenue |  $ 29,356,250.00 |
| Average order value | $ 1,061.36 | 
| Revenue per unit | $ 485.85 | 
| Average recorded unit price (line-item average) | $ 486.04 | 
| Total catalog customers |  18,484 |
| Purchasing customers | 18,484 |
| Revenue per purchasing customer| $ 1,588.20 | 
| Average orders per purchasing customer | 1.50 | 
| Total catalog products | 295 | 
| Products sold (positive-quanity records) | 130 | 
| Total orders | 27,659 | 
| Total units sold | 60,423 | 
| Average units per order | 2.18 | 

Revenue is based on the recorded sales amount. Order and customer averages use distinct order numbers and customer keys rather than sales line-item counts.

## Key Findings

| Finding | Supporting Evidence | Business Implication |
| :--- | :--- | :--- |
| Australia generates nearly as much revenue as the United States with a smaller customer base. | Australia: $9.06M and 3,591 customers; US: $9.16M and 7,482 customers. Australia has 52% fewer customers but generates only 1.1% less revenue. | Australia is a high-value market worth investigating for purchasing patterns that may inform customer development elsewhere. |
| Australia generates higher revenue per customer than the United States. | $2,523.02 versus $1,224.58 (2.06 times higher); Australia also has a higher average order value ($1,348.64 versus $992.67). | Product mix, spending and order frequency warrant further investigation. |
| Revenue is highly concentrated in bicycles. | Bikes account for $28,316,272, or 96.46% of total revenue. | Assess exposure to bicycle demand and investigate complementary product opportunities. |
| The top five revenue-generating products belong to the Mountain-200 model family. | Five variants collectively generate $6,671,859, or 22.73% of total revenue. | Investigate model-level concentration and the markets driving demand. |
| Revenue and sales volume are driven by different products. | The five highest-volume products are accessories and replacement products; none appears among the top five products by revenue. | Investigate whether high-volume products offer cross-selling or bundling opportunities. |
| Only 44.1% of catalog product keys appear in sales. | 130 product keys have recorded sales out of 295 catalog records. | Investigate product availability, lifecycle and dataset coverage before concluding that the remaining products are underperforming. |

## Strategic Recommendations

| Recommended Analysis | Business Rationale | Intended Decision Support |
| :--- | :--- | :--- |
| Segment customers and markets by purchasing behavior | Revenue per customer differs substantially across markets. | Identify high-value segments, repeat-purchase patterns and potential customer development opportunities. |
| Analyze product demand and revenue trends | Revenue is concentrated in bicycles and specific product variants. | Evaluate demand patterns, seasonal performance and opportunities to diversify product revenue. |
| Investigate pricing, cross-selling and bundling | High-volume products differ from high-revenue products. | Identify candidate product combinations and targeted promotional opportunities for subsequent testing. |

These are proposed analytical priorities, not validated revenue-growth interventions. Pricing changes or promotions would require further evidence and testing before their impact could be estimated.

## Limitations & Next Steps

### Limitations 

- **Data completeness:** Country is unspecified for 337 customers, gender for 15 customers, and birthdate is missing for 17. These limitations are addressed only in analyses that depend on the affected attributes. Additional data quality findings are recorded in the [exploratory workbook](analysis/exploratory_analysis.xlsx).
- **Reporting periods:** 2010 and 2014 are partial years, and 19 sales records lack order dates. Period comparisons must use comparable reporting windows.
- **Customer age and tenure:** Customer creation dates occur after the recorded sales period, so they are not assumed to represent acquisition dates. Any age-based analysis will use age at the relevant order date, or an explicitly documented historical reference date, rather than present-day age.
- **Profitability and pricing:** The product cost field is available, but its composition is not established; operating, fixed and other variable costs are unavailable. Detailed profitability analysis is therefore outside the current scope. Any subsequent product-level price–cost comparison would be exploratory and would not be presented as realized profit. Historical sales alone do not establish price elasticity or the causal impact of promotions.
- **Product availability:** Products without recorded sales cannot be assumed to have been stocked, offered throughout the reporting period or to have incurred inventory costs.

**Next Steps:** 

1. Extend the analysis with temporal trends, comparable-period growth, customer segmentation and product-level revenue contribution.
2. Investigate customer purchase frequency, market-specific product preferences and products frequently purchased together.
3. Develop visualizations and a dashboard to communicate the principal findings.
4. Prioritize three evidence-based revenue growth opportunities for further evaluation.

## Project Resources

- [Excel exploratory analysis workbook](analysis/exploratory_analysis.xlsx)
- [Database setup SQL](analysis/00_database_setup.sql)
- [Data validation SQL](analysis/01_data_validation.sql)
- [Exploratory data analysis SQL](analysis/02_exploratory_data_analysis.sql)
- [Original analytics dataset](https://github.com/DataWithBaraa/sql-data-analytics-project/tree/main/01_datasets/csv-files)
  - [Customer CSV](data/gold.dim_customers.csv)
  - [Product CSV](data/gold.dim_products.csv)
  - [Sales CSV](data/gold.fact_sales.csv)

To reproduce the analysis, create the project database in PostgreSQL, run the database setup script, import the corresponding CSVs into the three Gold tables (CSV format, comma delimiter, header row, matching column order), then run the validation and exploratory analysis scripts in sequence.

## Attribution

This project was adapted from [Data with Baraa's SQL Exploratory Data Analysis (EDA) Project](https://www.youtube.com/watch?v=6cJ5Ji8zSDg) and [source repository](https://github.com/DataWithBaraa/sql-data-analytics-project). The original tutorial uses SQL Server; the implementation was adapted for PostgreSQL and extended with additional validation, analytical documentation, business metrics and independent strategic interpretation.

**Analysis and strategic interpretation:** Christian Gamble

