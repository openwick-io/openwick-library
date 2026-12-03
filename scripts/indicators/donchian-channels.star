# name: Donchian Channels
# kind: indicator
# category: overlays
# tags: donchian, channels
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Donchian channels with midline.

length = param("length", 20)
hh = highest(high, length)
ll = lowest(low, length)
plot("Upper", hh, color="#22c55e")
plot("Middle", mul(add(hh, ll), 0.5), color="#8b95a7")
plot("Lower", ll, color="#f0616d")
