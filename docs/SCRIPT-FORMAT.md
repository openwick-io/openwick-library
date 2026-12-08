# Script format

A script is one `.star` file: a block of header comments followed by Starlark code. Starlark is a small Python
dialect. The complete language and built-in reference is in
[openwick-engine/docs/LANGUAGE.md](https://github.com/openwick-io/openwick-engine/blob/main/docs/LANGUAGE.md).

## Header

The header is the run of leading `# key: value` lines. The first line that does not match ends it.

| Key | Required | Rules |
|---|---|---|
| `name` | yes | Display name. |
| `kind` | yes | `indicator` (plots lines and levels) or `strategy` (emits signals, backtested in the app). |
| `category` | yes | One of: `trend`, `mean-reversion`, `momentum`, `breakout`, `volatility`, `volume`, `oscillators`, `overlays`, `scalping`, `swing`. |
| `tags` | no | Comma-separated list. |
| `version` | yes | Semver, `MAJOR.MINOR.PATCH`. Bump it when the script changes so installed copies show an update. |
| `author` | yes | Author name. |
| `license` | yes | An OSI-approved license identifier. Apache-2.0 is recommended. |
| `description` | yes | One line. It must say what the script actually does. |

## Body

- `param("name", default)` declares a user-adjustable input and returns its current value. A literal default (number,
  string, `True` or `False`) is picked up by the index builder and listed in the `params` field of the index entry.
- `signal(i, "buy" | "sell", stop=..., note=...)` emits a trade signal at bar `i` (strategies).
- `plot("Name", series, color="#rrggbb", pane="new")` draws a series. `pane="new"` puts it in its own pane;
  without it the series is drawn on the price chart.
- Price series are available as globals (`open`, `high`, `low`, `close`, `volume`), together with the indicator
  built-ins (`ema`, `sma`, `rsi`, `crossover`, `crossunder`, ...). See the language reference for the full list and
  exact signatures.

## Example

```python
# name: EMA Cross (minimal)
# kind: strategy
# category: trend
# tags: ema, crossover
# version: 1.0.0
# author: your-name
# license: Apache-2.0
# description: Go long when the fast EMA crosses above the slow EMA, exit when it crosses below.

fast = ema(close, param("fast", 12))
slow = ema(close, param("slow", 26))
up = crossover(fast, slow)
dn = crossunder(fast, slow)
for i in range(len(close)):
    if up[i]:
        signal(i, "buy", stop=close[i] * 0.97, note="cross up")
    if dn[i]:
        signal(i, "sell", note="cross down")
plot("Fast EMA", fast, color="#4f8cff")
plot("Slow EMA", slow, color="#f5a524")
```

`crossover` and `crossunder` return one value per bar, which is why the loop indexes them with `up[i]` and `dn[i]`.
The library's [ema-cross.star](../scripts/strategies/ema-cross.star) is the same idea with a percentage stop
parameter.

## Rules enforced by the index builder

`tools/build-index.mjs` fails on any of these:

- a required header key is missing, or `kind`, `category` or `version` has an invalid value;
- the file name is not lowercase-kebab-case (`[a-z0-9][a-z0-9-]`, 2 to 61 characters); the name without `.star` is the
  script id and must be unique;
- the file is larger than 64 KiB;
- the source contains `load(`: scripts must be a single file.

## Safety

The language has no imports, file, network or system access, and the engine enforces time and memory limits, so a
script cannot do anything harmful. Review is about quality: a script must do what its description says, with no
misleading names or claims and no performance promises. Nothing in this library is financial advice.
