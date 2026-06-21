# Lore Template

Copy `schemas/lore.yaml` into your universe's `lore/` directory and fill in:

```yaml
lore_id:
title:
type: >
  # cosmological law | myth | history | other — matters because a
  # cosmological law should never be contradicted later; a myth can be
  # unreliable in-universe.
era:
summary: >
  # The load-bearing field. Anything written downstream that touches
  # this lore entry must not contradict this summary.
related_characters:    # List.
related_locations:     # List.
```

Lore should explain a rule the universe stated but didn't justify, or
dramatize a relationship's history into something quotable — not exist as
a disconnected world bible. See `engines/lore-engine.md`.

Filled-in example: `ChozenLand/lore/the-choosing.yaml` (`type: cosmological
law` — formalizes the rule `universe.yaml`'s `magic` field only gestured
at).
