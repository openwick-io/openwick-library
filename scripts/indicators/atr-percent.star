# name: ATR % Volatility
# kind: indicator
# category: volatility
# tags: atr, volatility
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: ATR as a percentage of price: compare volatility across symbols.

pct = mul(div(atr(param("length", 14)), close), 100.0)
plot("ATR %", pct, color="#f0616d", pane="new")
plot("ATR % (avg)", sma(pct, 50), color="#8b95a7", pane="new")
