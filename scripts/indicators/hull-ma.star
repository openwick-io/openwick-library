# name: Hull Moving Average
# kind: indicator
# category: overlays
# tags: hull, moving-average
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Hull moving average: smooth, with less lag than an SMA or EMA of the same length.

def hull(src, n):
    half = wma(src, max(1, n // 2))
    return wma(sub(mul(half, 2.0), wma(src, n)), max(1, int(sqrt(n))))

plot("Hull MA", hull(close, param("length", 55)), color="#f5a524")
