# name: Chaikin Money Flow
# kind: indicator
# category: volume
# tags: cmf, volume, accumulation
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: CMF: volume weighted by where each bar closes in its range. Above 0 means closes near the high.

n = param("length", 20)
flow = []
for i in range(len(close)):
    size = high[i] - low[i]
    flow.append(volume[i] * ((close[i] - low[i]) - (high[i] - close[i])) / size if size > 0 else 0.0)
plot("CMF", div(sma(flow, n), sma(volume, n)), color="#22c55e", pane="new")
hline("Zero", 0, pane="new")
