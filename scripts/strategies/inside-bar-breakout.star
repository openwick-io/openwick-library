# name: Inside Bar Breakout
# kind: strategy
# category: breakout
# tags: inside-bar, price-action
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: In an uptrend: long when price closes above the high of the bar before an inside bar; stop at its low, exit below the EMA.

trend = ema(close, param("trend_len", 50))
wait = param("wait_bars", 3)
mother = -1
in_pos = False
stop = 0.0
for i in range(1, len(close)):
    if in_pos and low[i] <= stop:
        in_pos = False
    if in_pos and close[i] < trend[i]:
        in_pos = False
        signal(i, "close", note="Close below the EMA")
    elif not in_pos and mother >= 0 and i - mother <= wait + 1 and close[i] > high[mother] and close[i] > trend[i]:
        in_pos = True
        stop = low[mother]
        mother = -1
        signal(i, "buy", stop=stop, note="Inside bar breakout")
    if high[i] < high[i - 1] and low[i] > low[i - 1]:
        mother = i - 1
plot("Trend EMA", trend, color="#f5a524")
