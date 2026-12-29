# name: Parabolic SAR
# kind: indicator
# category: overlays
# tags: sar, trailing-stop
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Wilder's parabolic stop-and-reverse level, drawn as a line.

step = param("step", 0.02)
limit = param("max", 0.2)
sar = []
rising = True
af = step
extreme = 0.0
for i in range(len(close)):
    if i == 0:
        sar.append(low[0])
        extreme = high[0]
        continue
    s = sar[i - 1] + af * (extreme - sar[i - 1])
    # The level may not enter the range of the last two bars.
    if rising:
        s = min(s, low[i - 1], low[max(0, i - 2)])
        if low[i] < s:
            rising = False
            s = max(extreme, high[i])
            extreme = low[i]
            af = step
        elif high[i] > extreme:
            extreme = high[i]
            af = min(limit, af + step)
    else:
        s = max(s, high[i - 1], high[max(0, i - 2)])
        if high[i] > s:
            rising = True
            s = min(extreme, low[i])
            extreme = high[i]
            af = step
        elif low[i] < extreme:
            extreme = low[i]
            af = min(limit, af + step)
    sar.append(s)
plot("SAR", sar, color="#4f8cff")
