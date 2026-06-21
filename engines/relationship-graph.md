# Relationship Graph

Takes: two or more `schemas/character.yaml` instances from the Character
Forge.

Produces: one `schemas/relationship.yaml` instance per modeled pair —
`character_a`, `character_b`, `type`, `description`, `tension`, `history`,
`status`.

This engine is the concrete, narrative-scoped instance of the more general
**Graph** domain in `docs/CHOZEN_ONTOLOGY.md` (Node Types: Character,
Location, Theme, Symbol, Artifact, Event, Scene, Story; Edge Types: loves,
fears, contains, causes, appears_in, symbolizes, evolves_into). A
relationship is an edge between two Character nodes; `type` should draw from
or extend that edge-type vocabulary rather than inventing an unrelated
taxonomy per universe.

## How it operates

1. `tension` is the field that actually does work — `type: romantic` or
   `type: rivalry` alone tells you nothing a reader couldn't guess. Write
   the specific disagreement, not the relationship category.
2. Per `docs/CHOZEN_PHILOSOPHY.md`'s "Relationships Before Objects": don't
   create a relationship just because two characters share a scene. Create
   one when their goals/fears (from Character Forge) actually interact.
3. `status` should be honest about whether the tension is resolved,
   ongoing, or load-bearing for the whole universe — Scene Graph and Story
   Engine need to know whether a relationship is available to evolve.

## Worked example

`ChozenLand/relationships/askara-thend.yaml` — explicitly marked
`status: unresolved, ongoing, load-bearing for the whole universe`,
because every age of the Inkweld replays this one argument at cosmic scale.
