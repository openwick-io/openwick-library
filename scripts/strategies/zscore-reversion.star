# name: Z-Score Reversion
# kind: strategy
# category: mean-reversion
# tags: z-score, statistics, mean-reversion
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Long when price is far below its average, measured in standard deviations, inside a long-term uptrend; exit back at the average.

n = param("length", 20)
entry = param("entry_z", 2.0)
avg = sma(close, n)
z = div(sub(close, avg), stdev(close, n))
trend = sma(close, param("trend_len", 200))
a = atr(14)
stop_atr = param("stop_atr", 3.0)
in_pos = False
stop = 0.0
for i in range(len(close)):
    if in_pos and low[i] <= stop:
        in_pos = False
    if not in_pos and z[i] < -entry and close[i] > trend[i]:
        in_pos = True
        stop = close[i] - stop_atr * a[i]
        signal(i, "buy", stop=stop, note="Far below the average")
    elif in_pos and z[i] >= 0:
        in_pos = False
        signal(i, "close", note="Back at the average")
plot("Z-score", z, color="#4f8cff", pane="new")
hline("Entry", -entry, color="#22c55e", pane="new")
hline("Average", 0, pane="new")
