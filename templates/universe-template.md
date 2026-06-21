# Universe Template

Copy `schemas/universe.yaml` into your universe's directory and fill in:

```yaml
name:               # Evocative, specific. Not "Untitled Project."
themes:             # 2-4 load-bearing claims, not single words.
                    # e.g. "what becomes real only by being witnessed"
history: >
  # What happened before this universe's stories begin? 1-3 sentences
  # is enough at this stage — Lore Engine will expand it later.
technology:         # Or "none" — say so explicitly rather than leaving blank.
magic: >
  # The universe's governing law: why do things happen the way they do?
  # This is usually the single field that generates the most downstream
  # conflict. Don't skip it even in a hard-sci-fi setting — call it
  # "physics" or "the one rule" if "magic" doesn't fit.
cultures:           # List. Can be one entry if the universe is small/intimate.
locations:          # List. Name the places your first scenes will need.
```

See `engines/universe-forge.md` for how this gets used downstream, and
`ChozenLand/universe/universe.yaml` for a filled-in example.
