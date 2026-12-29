# name: Ichimoku Cloud
# kind: indicator
# category: overlays
# tags: ichimoku, cloud, trend
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Ichimoku conversion line, base line and the two cloud edges for the current bar. The part of the cloud ahead of price and the lagging line are not drawn.

def middle(n):
    return mul(add(highest(high, n), lowest(low, n)), 0.5)

def shifted(series, n):
    # Moved n bars to the right: bar i shows the value of bar i - n.
    return [series[i - n] if i >= n else nan() for i in range(len(series))]

conversion = middle(param("conversion", 9))
base = middle(param("base", 26))
shift = param("shift", 26)
span_a = shifted(mul(add(conversion, base), 0.5), shift)
span_b = shifted(middle(param("span_b", 52)), shift)

plot("Conversion", conversion, color="#4f8cff")
plot("Base", base, color="#f0616d")
plot("Span A", span_a, color="#22c55e")
plot("Span B", span_b, color="#f5a524")
