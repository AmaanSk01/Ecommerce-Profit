# Ecommerce Profit — Nebula

**Author:** Amaan Shaikh  
**Project type:** Portfolio / demo project  
**Data status:** Demo data only. Shopify, Amazon and eBay are modelled channels; no real store, marketplace, customer or employer data is used, and no real sales or profit results are claimed.

## Overview
Nebula explores ecommerce profitability across Shopify, Amazon and eBay, showing how revenue is reduced by product costs, fees, fulfilment, returns, discounts and advertising to reach contribution profit.

## Repository structure
- `dashboard/index.html` — interactive demo dashboard with profit waterfall, channel comparison and price/advertising/returns simulator
- `sql/ecommerce_profit_analysis.sql` — channel waterfall, product profitability, refund burden and monthly trend queries
- `python/ecommerce_profit_analysis.py` — demo channel profit waterfall and scenario simulator (pandas)
- `dax/measures.dax` — Power BI measures for net revenue, contribution profit/margin and simulated scenarios

## Profit waterfall
Gross sales → discounts and returns → net revenue → cost of goods sold → marketplace/payment fees → fulfilment → advertising → contribution profit and margin.

## Limitations
- All data are demo data; channel fees and costs are simplified.
- Simulator outputs are scenarios based on assumptions, not forecasts.
- No employer, client, store or production deployment is claimed.
