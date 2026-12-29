# name: ADX and DMI
# kind: indicator
# category: trend
# tags: adx, dmi, trend-strength
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Wilder's ADX (trend strength) with +DI and -DI (trend direction).

n = param("length", 14)
plus = []
minus = []
for i in range(len(close)):
    up = high[i] - high[i - 1] if i > 0 else 0.0
    down = low[i - 1] - low[i] if i > 0 else 0.0
    plus.append(up if up > down and up > 0 else 0.0)
    minus.append(down if down > up and down > 0 else 0.0)
a = atr(n)
di_plus = mul(div(rma(plus, n), a), 100.0)
di_minus = mul(div(rma(minus, n), a), 100.0)
dx = []
for i in range(len(close)):
    total = di_plus[i] + di_minus[i]
    dx.append(100.0 * abs(di_plus[i] - di_minus[i]) / total if total > 0 else nan())
adx = rma(dx, n)

plot("ADX", adx, color="#f5a524", pane="new")
plot("+DI", di_plus, color="#22c55e", pane="new")
plot("-DI", di_minus, color="#f0616d", pane="new")
hline("Trend", param("level", 25.0), pane="new")
