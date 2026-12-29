# name: ADX Trend Filter
# kind: strategy
# category: trend
# tags: adx, dmi, trend
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Long when ADX is above the level and +DI is above -DI; exit when -DI takes over. ATR stop.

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

level = param("level", 25.0)
stop_atr = param("stop_atr", 3.0)
in_pos = False
stop = 0.0
for i in range(1, len(close)):
    if in_pos and low[i] <= stop:
        in_pos = False
    strong = di_plus[i] > di_minus[i] and adx[i] > level
    before = di_plus[i - 1] > di_minus[i - 1] and adx[i - 1] > level
    if not in_pos and strong and not before:
        in_pos = True
        stop = close[i] - stop_atr * a[i]
        signal(i, "buy", stop=stop, note="Strong uptrend")
    elif in_pos and di_minus[i] > di_plus[i]:
        in_pos = False
        signal(i, "close", note="-DI above +DI")
plot("ADX", adx, color="#f5a524", pane="new")
plot("+DI", di_plus, color="#22c55e", pane="new")
plot("-DI", di_minus, color="#f0616d", pane="new")
