# name: Money Flow Index
# kind: indicator
# category: volume
# tags: mfi, volume, oscillator
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: MFI: an RSI-like oscillator that weighs price moves by traded volume.

n = param("length", 14)
typical = div(add(add(high, low), close), 3.0)
gain = [nan()]
loss = [nan()]
for i in range(1, len(close)):
    flow = typical[i] * volume[i]
    gain.append(flow if typical[i] > typical[i - 1] else 0.0)
    loss.append(flow if typical[i] < typical[i - 1] else 0.0)
g = sma(gain, n)
l = sma(loss, n)
plot("MFI", mul(div(g, add(g, l)), 100.0), color="#4f8cff", pane="new")
hline("Overbought", param("overbought", 80.0), color="#f0616d", pane="new")
hline("Oversold", param("oversold", 20.0), color="#22c55e", pane="new")
