# name: Keltner Channels
# kind: indicator
# category: overlays
# tags: keltner, channel, atr
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Keltner channels: an EMA with bands at a multiple of the ATR.

mid = ema(close, param("length", 20))
width = mul(atr(param("atr_len", 10)), param("mult", 2.0))
plot("Upper", add(mid, width), color="#8b95a7")
plot("Middle", mid, color="#f5a524")
plot("Lower", sub(mid, width), color="#8b95a7")
