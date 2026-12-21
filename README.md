# Retail Sales & Inventory Optimization Analytics

## Overview
Retail stores lose revenue when fast-selling products run out of stock, while slow-moving inventory sits unsold in warehouses and ties up cash. Using **73,100 daily store-product records** across 5 stores, 20 SKUs, and 4 regions, this project identifies where stock-outs and overstocking happen, calculates the financial impact, and estimates how much profit can be recovered through better replenishment planning.

## Workflow & Tools
- **Python (`pandas`, `numpy`, `matplotlib`, `seaborn`):** Standardized date formats and text labels, removed duplicate daily store-product entries, checked price and inventory distributions for outliers using IQR, and calculated `net_price`, `actual_revenue`, `stockout_units`, `stockout_loss`, and `unsold_units` in `retail_cleaning_eda.ipynb`.
- **Excel (`VLOOKUP`, `SUMIFS`):** Built a financial simulator (`retail_whatif_simulator.xlsx`) linking category margins and holding costs to measure lost profit and dead-stock expenses, showing that cutting stock-outs by **15%** recovers **₹48.05K** in direct revenue (**₹16,065** in gross profit).
- **dbt + DuckDB (`SQL`):** Transformed the cleaned dataset into a Star Schema (`fct_inventory_sales`, `dim_stores`, `dim_products`) inside `retail_dbt/models/marts/` and ran automated `dbt test` checks for uniqueness and null values.
- **Power BI (`DAX`):** Linked the Star Schema tables, created custom DAX measures, and built a 1-page interactive dashboard (`retail-inventory-analytics.pbix`) tracking monthly revenue vs. stock-out trends, SKU trade-offs, category losses, and seasonal demand gaps.

## Key Findings & Recommendations
- Across all stores, total sales reached **₹194.72M**, while empty shelves caused **₹320.34K** in lost sales (**3.19%** stock-out rate) and **3.99M** items sat unsold in storage (**37.52%** overstocked rate).
- **Furniture (₹67K)** and **Clothing (₹66K)** lost the most money to empty shelves, while products like **P0019** and **P0007** frequently ran out of stock in some stores while piling up unsold in others. **Recommendation:** Move existing stock of P0019 and P0007 from slow stores to busy stores instead of ordering more, and cut back orders on slow-moving items like **P0017**.
- Customer buying peaked in **Spring (1,031K units)** and **Winter (1,025K units)**. **Recommendation:** Restock popular items 3 to 4 weeks before Spring and Winter begin—cutting stock-outs by just **15%** recovers **₹48.05K** in lost sales (**₹16,065** in direct profit).

## Dashboard
![Power BI Dashboard](dashboard_overview.png)
