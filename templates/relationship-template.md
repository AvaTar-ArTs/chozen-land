# Relationship Template

Copy `schemas/relationship.yaml` into your universe's `relationships/`
directory and fill in:

```yaml
character_a:
character_b:
type: >
  # Draw from the Graph ontology's edge types where they fit (loves,
  # fears, causes, evolves_into...) or name your own — but don't stop
  # at the label. The `tension` field below is what actually matters.
description: >
  # What this relationship looks like in practice, in this universe.
tension: >
  # The specific disagreement between these two characters' goals/fears.
  # This is the field that does the real work — write it concretely.
history: >
  # How long has this tension existed? Since when?
status: >
  # Resolved, ongoing, or load-bearing for the whole universe? Be
  # honest — Scene Graph and Story Engine need to know.
```

Only create a relationship file when two characters' goals/fears (from
Character Forge) actually interact — not just because they share a scene.
See `engines/relationship-graph.md`.

Filled-in example: `ChozenLand/relationships/askara-thend.yaml`.
