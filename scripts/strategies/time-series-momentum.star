# name: Time-Series Momentum
# kind: strategy
# category: momentum
# tags: momentum, trend, rebalancing
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Checks the return over a long window at fixed steps: long while it is positive, out of the market while it is negative.

look = param("lookback", 90)
every = param("check_every", 7)
bar = time[1] - time[0] if len(time) > 1 else 1.0
momentum = roc(close, look)
in_pos = False
for i in range(len(close)):
    # Fixed to the calendar, so the check days do not move when more history is loaded.
    if floor(time[i] / bar) % every != 0 or is_nan(momentum[i]):
        continue
    if not in_pos and momentum[i] > 0:
        in_pos = True
        signal(i, "buy", note="Positive momentum")
    elif in_pos and momentum[i] <= 0:
        in_pos = False
        signal(i, "close", note="Momentum is gone")
plot("Momentum %", momentum, color="#4f8cff", pane="new")
hline("Zero", 0, pane="new")
