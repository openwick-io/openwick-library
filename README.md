# Openwick Library

Free, open-source indicators and strategies for [Openwick](https://openwick.io). They're written in Starlark, a
small Python dialect.

The Openwick app (web and desktop) loads this library straight from GitHub. **You don't need an account, and no
Openwick server is involved.** Scripts run on your own device, in the app's sandboxed engine
([openwick-engine](https://github.com/openwick-io/openwick-engine)). Open **Indicators & Strategies → Community** in
the app, then click **Add to chart** or **Install**.

```
scripts/indicators/*.star   indicators (plot lines and levels)
scripts/strategies/*.star   strategies (emit buy / sell / close signals; backtested in the app)
index.json                  generated catalogue the app reads (do not edit by hand)
tools/build-index.mjs       validates every script header and regenerates index.json
```

## A script

```python
# name: EMA Cross
# kind: strategy
# category: trend
# tags: ema, crossover, trend
# version: 1.0.0
# author: openwick
# license: Apache-2.0
# description: Go long when the fast EMA crosses above the slow EMA.

fast = ema(close, param("fast", 12))
slow = ema(close, param("slow", 26))
for i in range(len(close)):
    if crossover(fast, slow, i):
        signal(i, "buy", stop=close[i] * 0.97, note="EMA cross up")
    elif crossunder(fast, slow, i):
        signal(i, "sell", note="EMA cross down")
plot("Fast EMA", fast, color="#4f8cff")
plot("Slow EMA", slow, color="#f5a524")
```

The language reference (every built-in, with examples) is in
[openwick-engine/docs/LANGUAGE.md](https://github.com/openwick-io/openwick-engine/blob/main/docs/LANGUAGE.md).

## Contributing a script

1. Fork, then add `scripts/indicators/<your-script>.star` or `scripts/strategies/<your-script>.star`
   (lowercase-kebab-case file name, which becomes its id).
2. Start it with the header above. Allowed `category` values: trend, mean-reversion, momentum, breakout,
   volatility, volume, oscillators, overlays, scalping, swing. `license` must be an OSI-approved license (Apache-2.0
   recommended). Bump `version` when you change a script, so installed copies show an update.
3. Run `node tools/build-index.mjs` and commit `index.json` along with your script.
4. Open a pull request. CI validates the header and index. A maintainer reviews every script before it's merged.

Scripts can't do anything harmful: the language has no imports, file, network or system access, and the engine
enforces time and memory limits. Review is still about quality. A script must do what its description says, with
no misleading names or claims, and no performance promises. Not financial advice.

## Licence

The repository and the scripts by `openwick` are Apache-2.0. Each script states its own licence in its header.
