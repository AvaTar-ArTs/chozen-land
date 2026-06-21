# Character Template

Copy `schemas/character.yaml` into your universe's `characters/` directory
and fill in:

```yaml
name:
archetype:          # A label, but not a crutch — goal/fear/wound below
                    # should do the actual work.
goal: >
  # What does this character want, derived from the universe's governing
  # law (the `magic` field in universe.yaml) — not a generic want.
fear: >
  # A specific, personal version of what the universe's law makes
  # possible to lose.
wound: >
  # What already happened to them because of (or despite) that fear.
symbol:             # A concrete object/image, not an abstract concept.
voice: >
  # How they talk: cadence, what they avoid saying. One or two lines.
visual_signature: > # Concrete enough to hand to an image generator directly.
```

Before moving on: does this character's `goal` pull against another
character's `goal` in the same universe? If not, Relationship Graph will
have nothing to model between them — see `engines/character-forge.md`.

Filled-in examples: `ChozenLand/characters/askara.yaml`,
`ChozenLand/characters/thend.yaml`.
