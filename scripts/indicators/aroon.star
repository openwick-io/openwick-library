# name: Aroon
# kind: indicator
# category: trend
# tags: aroon, trend
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Aroon up and down: how recently the highest high and the lowest low happened.

n = param("length", 25)
hh = highest(high, n + 1)
ll = lowest(low, n + 1)
up = []
down = []
for i in range(len(close)):
    if is_nan(hh[i]):
        up.append(nan())
        down.append(nan())
        continue
    since_high = 0
    find_high = True
    since_low = 0
    find_low = True
    for k in range(n + 1):
        if find_high and high[i - k] == hh[i]:
            since_high = k
            find_high = False
        if find_low and low[i - k] == ll[i]:
            since_low = k
            find_low = False
        if not find_high and not find_low:
            break
    up.append(100.0 * (n - since_high) / n)
    down.append(100.0 * (n - since_low) / n)
plot("Aroon up", up, color="#22c55e", pane="new")
plot("Aroon down", down, color="#f0616d", pane="new")
