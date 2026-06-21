# Lore Engine

Takes: Universe + Characters + Relationships.

Produces: one or more `schemas/lore.yaml` instances — `lore_id`, `title`,
`type`, `era`, `summary`, `related_characters`, `related_locations`.

## How it operates

1. Lore should explain a rule the Universe Forge stated but didn't justify,
   or dramatize a relationship's history into something quotable. It is not
   a separate world bible disconnected from Character/Relationship output.
2. `type` distinguishes cosmological law from myth from plain history —
   useful so the Intelligence layer (continuity/lore auditing, per
   `docs/CHOZEN_ONTOLOGY.md`) can check different things against each kind:
   a cosmological law should never be contradicted by a later scene; a myth
   *can* be unreliable in-universe.
3. `summary` is the load-bearing field. Per `docs/CHOZEN_PHILOSOPHY.md`'s
   "Truth Before Generation," anything written downstream (scenes, stories)
   that touches this lore entry must not contradict its summary — this is
   the canon a Continuity Engine would check against, once one exists.

## Worked example

`ChozenLand/lore/the-choosing.yaml` (`type: cosmological law`) — formalizes
the Inkweld's central rule (Witnessed twice, Greying) that `universe.yaml`'s
`magic` field only gestured at, and explicitly cross-references the
characters and locations it governs via `related_characters` /
`related_locations`.
