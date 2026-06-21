# Character Forge

Takes: a `schemas/universe.yaml` instance from the Universe Forge.

Produces: one or more `schemas/character.yaml` instances — `name`,
`archetype`, `goal`, `fear`, `wound`, `symbol`, `voice`, `visual_signature`.

## How it operates

1. Derive `goal`, `fear`, and `wound` from the universe's central rule, not
   from a generic archetype list. A character's fear should be a personal,
   specific version of what the universe's magic/law makes possible to lose.
2. `goal` and `fear` should pull in different directions for at least one
   pair of characters in the same universe — that tension is what
   Relationship Graph needs to do its job. A cast where everyone wants the
   same thing for the same reason has no relationships worth modeling, only
   allies.
3. `voice` is easy to skip and shouldn't be — a one-line description of how
   a character talks (cadence, what they avoid saying) does more to keep
   later writing consistent than a paragraph of backstory.
4. `visual_signature` should be renderable: a detail concrete enough that
   an image-generation prompt could use it directly, not just a mood.

## Worked example

`ChozenLand/characters/` — Askara (the First Draft) and Thend (the Last
Page) have goals that directly oppose each other (keep drafting forever vs.
find one story worth closing) because both goals are different reactions to
the same universal law: nothing is real until Witnessed twice.
