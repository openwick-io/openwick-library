# name: Ichimoku Cloud Breakout
# kind: strategy
# category: trend
# tags: ichimoku, cloud, breakout
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Long when price closes above the cloud with the conversion line above the base line; exit on a close below the base line.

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

in_pos = False
stop = 0.0
for i in range(1, len(close)):
    if in_pos and low[i] <= stop:
        in_pos = False
    top = max(span_a[i], span_b[i])
    top_before = max(span_a[i - 1], span_b[i - 1])
    if is_nan(span_a[i - 1]) or is_nan(span_b[i - 1]):
        continue
    if not in_pos and close[i] > top and close[i - 1] <= top_before and conversion[i] > base[i]:
        in_pos = True
        stop = min(span_a[i], span_b[i])
        signal(i, "buy", stop=stop, note="Close above the cloud")
    elif in_pos and close[i] < base[i]:
        in_pos = False
        signal(i, "close", note="Close below the base line")
plot("Conversion", conversion, color="#4f8cff")
plot("Base", base, color="#f0616d")
plot("Span A", span_a, color="#22c55e")
plot("Span B", span_b, color="#f5a524")
