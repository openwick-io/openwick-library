# name: MACD Histogram
# kind: indicator
# category: oscillators
# tags: macd, momentum
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: MACD, signal and histogram in a separate pane.

m = macd(close, param("fast", 12), param("slow", 26), param("signal", 9))
plot("Histogram", m["hist"], color="#8b95a7", pane="new")
plot("MACD", m["macd"], color="#4f8cff", pane="new")
plot("Signal", m["signal"], color="#f5a524", pane="new")
hline("Zero", 0.0, color="#4b5563", pane="new")
