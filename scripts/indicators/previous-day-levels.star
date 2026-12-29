# name: Previous Day High and Low
# kind: indicator
# category: overlays
# tags: levels, support, resistance, intraday
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: High and low of the previous UTC day, for intraday charts.

DAY_MS = 86400000.0
prev_high = []
prev_low = []
last_high = nan()
last_low = nan()
day_high = 0.0
day_low = 0.0
day = -1.0
for i in range(len(close)):
    d = floor(time[i] / DAY_MS)
    if d != day:
        # The first day of the data can be cut off, so it does not count.
        if day >= 0 and day != floor(time[0] / DAY_MS):
            last_high = day_high
            last_low = day_low
        day = d
        day_high = high[i]
        day_low = low[i]
    else:
        day_high = max(day_high, high[i])
        day_low = min(day_low, low[i])
    prev_high.append(last_high)
    prev_low.append(last_low)

plot("Previous high", prev_high, color="#22c55e")
plot("Previous low", prev_low, color="#f0616d")
