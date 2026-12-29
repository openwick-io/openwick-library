# name: NR7 Breakout
# kind: strategy
# category: breakout
# tags: nr7, volatility, breakout
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: After the narrowest bar of the last seven: long on a close above its high; stop at its low, exit after a number of bars.

n = param("length", 7)
hold = param("hold_bars", 10)
wait = param("wait_bars", 3)
size = sub(high, low)
narrow = lowest(size, n)
trend = sma(close, param("trend_len", 100))
setup = -1
entry = -1
stop = 0.0
for i in range(len(close)):
    if entry >= 0 and low[i] <= stop:
        entry = -1
    if entry >= 0 and i - entry >= hold:
        entry = -1
        signal(i, "close", note="Time exit")
    elif entry < 0 and setup >= 0 and i - setup <= wait and close[i] > high[setup] and close[i] > trend[i]:
        entry = i
        stop = low[setup]
        setup = -1
        signal(i, "buy", stop=stop, note="Break of a narrow bar")
    if size[i] > 0 and size[i] == narrow[i]:
        setup = i
plot("Trend", trend, color="#8b95a7")
