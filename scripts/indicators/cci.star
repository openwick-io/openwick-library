# name: Commodity Channel Index
# kind: indicator
# category: oscillators
# tags: cci, oscillator
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: CCI: distance of the typical price from its average, in units of the mean deviation.

n = param("length", 20)
typical = div(add(add(high, low), close), 3.0)
avg = sma(typical, n)
cci = []
for i in range(len(close)):
    if is_nan(avg[i]):
        cci.append(nan())
        continue
    dev = 0.0
    for x in typical[i - n + 1:i + 1]:
        dev += abs(x - avg[i])
    dev = dev / n
    cci.append((typical[i] - avg[i]) / (0.015 * dev) if dev > 0 else 0.0)
plot("CCI", cci, color="#4f8cff", pane="new")
hline("Upper", 100, pane="new")
hline("Lower", -100, pane="new")
