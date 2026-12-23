"""Ecommerce profit analysis (Nebula).

Author: Amaan Shaikh (portfolio/demo project).
Data: illustrative demo channels defined below. Shopify, Amazon and eBay
are modelled channels; no real store or employer results are claimed.
Requires: pandas
"""

import pandas as pd


def demo_channels() -> pd.DataFrame:
    return pd.DataFrame([
        # channel, orders, aov, cogs_rate, fee_rate, fulfilment/order,
        # return_rate, advertising spend
        ("Shopify", 4200, 58, 0.38, 0.029, 6.20, 0.07, 31000),
        ("Amazon", 6100, 46, 0.40, 0.150, 5.40, 0.09, 38000),
        ("eBay", 2600, 41, 0.36, 0.128, 4.80, 0.06, 9000),
    ], columns=["channel", "orders", "average_order_value", "cogs_rate",
                "fee_rate", "fulfilment_per_order", "return_rate", "ad_spend"])


def profit_waterfall(df: pd.DataFrame, price_change_pct: float = 0.0,
                     ad_change_pct: float = 0.0,
                     return_change_pp: float = 0.0) -> pd.DataFrame:
    """Build the demo profit waterfall and optional simulator scenario."""
    out = df.copy()
    out["gross_sales"] = (out["orders"] * out["average_order_value"]
                           * (1 + price_change_pct / 100))
    out["returns_value"] = out["gross_sales"] * (
        out["return_rate"] + return_change_pp / 100).clip(lower=0)
    out["net_revenue"] = out["gross_sales"] - out["returns_value"]
    out["cogs"] = out["net_revenue"] * out["cogs_rate"]
    out["fees"] = out["net_revenue"] * out["fee_rate"]
    out["fulfilment"] = out["orders"] * out["fulfilment_per_order"]
    out["advertising"] = out["ad_spend"] * (1 + ad_change_pct / 100)
    out["contribution_profit"] = (
        out["net_revenue"] - out["cogs"] - out["fees"]
        - out["fulfilment"] - out["advertising"])
    out["contribution_margin"] = out["contribution_profit"] / out["net_revenue"]
    return out


def main() -> None:
    channels = demo_channels()
    print("DEMO DATA: modelled channels only")
    base = profit_waterfall(channels)
    cols = ["channel", "net_revenue", "cogs", "fees", "fulfilment",
            "advertising", "contribution_profit", "contribution_margin"]
    print(base[cols].round(2).to_string(index=False))
    print("\nScenario: +5% price, +20% advertising, +2pp returns")
    scenario = profit_waterfall(channels, 5, 20, 2)
    print(scenario[["channel", "contribution_profit", "contribution_margin"]]
          .round(2).to_string(index=False))


if __name__ == "__main__":
    main()
