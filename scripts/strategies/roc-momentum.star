# name: ROC Momentum Burst
# kind: strategy
# category: momentum
# tags: roc, momentum
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Rate-of-change momentum burst above a threshold, filtered by the 50 EMA.

r = roc(close, param("length", 12))
threshold = param("threshold", 4.0)
trend = ema(close, 50)
in_pos = False
for i in range(1, len(close)):
    if not in_pos and r[i - 1] < threshold and r[i] >= threshold and close[i] > trend[i]:
        in_pos = True
        signal(i, "buy", stop=trend[i], note="Momentum burst")
    elif in_pos and r[i] < 0.0:
        in_pos = False
        signal(i, "close", note="Momentum faded")
plot("ROC", r, color="#22c55e", pane="new")
hline("Threshold", threshold, color="#f5a524", pane="new")
