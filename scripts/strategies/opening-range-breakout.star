# name: Opening Range Breakout
# kind: strategy
# category: breakout
# tags: intraday, opening-range, breakout
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Intraday: long on the first close above the range of the first hours of the UTC day; exit at the start of the last hour. Use bars of one hour or less.

DAY_MS = 86400000.0
HOUR_MS = 3600000.0
hours = param("range_hours", 4)
range_high = []
range_low = []
hi = nan()
lo = nan()
day = -1.0
in_pos = False
done = False
stop = 0.0
for i in range(len(close)):
    d = floor(time[i] / DAY_MS)
    since = time[i] - d * DAY_MS
    if d != day:
        if in_pos:
            in_pos = False
            signal(i, "close", note="New day")
        day = d
        # Only a day that is complete from its first bar has a real opening range.
        done = since > 0
        hi = nan() if done else high[i]
        lo = nan() if done else low[i]
    elif since < hours * HOUR_MS and not done:
        hi = max(hi, high[i])
        lo = min(lo, low[i])
    range_high.append(hi)
    range_low.append(lo)
    if in_pos and low[i] <= stop:
        in_pos = False
    if in_pos and since >= DAY_MS - HOUR_MS:
        in_pos = False
        signal(i, "close", note="End of the day")
    elif not in_pos and not done and since >= hours * HOUR_MS and since < DAY_MS - 2 * HOUR_MS and close[i] > hi:
        in_pos = True
        done = True
        stop = lo
        signal(i, "buy", stop=stop, note="Above the opening range")
plot("Range high", range_high, color="#22c55e")
plot("Range low", range_low, color="#f0616d")
