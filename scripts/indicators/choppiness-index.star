# name: Choppiness Index
# kind: indicator
# category: volatility
# tags: choppiness, range, trend-strength
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Choppiness index: high values mean a sideways market, low values a trending one.

n = param("length", 14)
moves = mul(sma(tr(), n), n)
span = sub(highest(high, n), lowest(low, n))
chop = []
for i in range(len(close)):
    chop.append(100.0 * log(moves[i] / span[i]) / log(n) if n > 1 and moves[i] > 0 and span[i] > 0 else nan())
plot("Choppiness", chop, color="#a78bfa", pane="new")
hline("Sideways", 61.8, color="#f5a524", pane="new")
hline("Trending", 38.2, color="#22c55e", pane="new")
