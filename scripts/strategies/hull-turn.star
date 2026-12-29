# name: Hull MA Turn
# kind: strategy
# category: swing
# tags: hull, moving-average, swing
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Long when the Hull moving average turns up above a long EMA; exit when it turns down. ATR stop.

def hull(src, n):
    half = wma(src, max(1, n // 2))
    return wma(sub(mul(half, 2.0), wma(src, n)), max(1, int(sqrt(n))))

h = hull(close, param("length", 55))
trend = ema(close, param("trend_len", 200))
a = atr(14)
stop_atr = param("stop_atr", 3.0)
in_pos = False
stop = 0.0
for i in range(2, len(close)):
    if in_pos and low[i] <= stop:
        in_pos = False
    if not in_pos and h[i] > h[i - 1] and h[i - 1] <= h[i - 2] and close[i] > trend[i]:
        in_pos = True
        stop = close[i] - stop_atr * a[i]
        signal(i, "buy", stop=stop, note="Hull MA turns up")
    elif in_pos and h[i] < h[i - 1]:
        in_pos = False
        signal(i, "close", note="Hull MA turns down")
plot("Hull MA", h, color="#f5a524")
plot("Trend EMA", trend, color="#8b95a7")
