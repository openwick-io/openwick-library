# name: Williams %R
# kind: indicator
# category: oscillators
# tags: williams, oscillator
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Williams %R: where the close sits in the recent high-low range (0 = high, -100 = low).

n = param("length", 14)
hh = highest(high, n)
ll = lowest(low, n)
plot("%R", mul(div(sub(hh, close), sub(hh, ll)), -100.0), color="#a78bfa", pane="new")
hline("Overbought", param("overbought", -20.0), color="#f0616d", pane="new")
hline("Oversold", param("oversold", -80.0), color="#22c55e", pane="new")
