# name: Relative Volume
# kind: indicator
# category: volume
# tags: volume, rvol
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Volume of each bar compared with the average of the bars before it (1 = normal).

n = param("length", 20)
avg = sma(volume, n)
rel = [nan()]
for i in range(1, len(close)):
    rel.append(volume[i] / avg[i - 1] if avg[i - 1] > 0 else nan())
plot("Relative volume", rel, color="#4f8cff", pane="new")
hline("Normal", 1, pane="new")
hline("High", param("high_level", 2.0), color="#f5a524", pane="new")
