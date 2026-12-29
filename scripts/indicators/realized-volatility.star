# name: Realized Volatility
# kind: indicator
# category: volatility
# tags: volatility, annualized
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Standard deviation of the log returns, as a yearly percentage for a market that never closes.

n = param("length", 30)
returns = [nan()]
for i in range(1, len(close)):
    returns.append(log(close[i] / close[i - 1]))
# Bars per year from the bar length. The smallest step ignores gaps in the data.
step = 0.0
for i in range(1, min(len(time), 50)):
    gap = time[i] - time[i - 1]
    step = gap if step == 0.0 else min(step, gap)
per_year = 365.0 * 86400000.0 / step if step > 0 else 0.0
plot("Volatility %", mul(stdev(returns, n), 100.0 * sqrt(per_year)), color="#f5a524", pane="new")
