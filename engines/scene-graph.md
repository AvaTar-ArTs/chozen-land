# Scene Graph

Takes: Lore + Characters + Relationships.

Produces: one or more `schemas/scene.yaml` instances, connected into a
**typed DAG** via each scene's `links` field — `scene_id`, `title`,
`emotion`, `location`, `characters`, `conflict`, `story_purpose`,
`visual_language`, `links`.

## Resolved: how scenes connect

This was an open design question (linear sequence vs. typed DAG vs.
untyped graph) flagged repeatedly across this repo's design history and
never settled — "Scene Graph" was named eight separate times in the
original design conversation without ever specifying an edge.

**Decision: typed DAG edges.** Each scene's `links` field is a list of
`{ target: <scene_id>, type: <edge type> }` entries. Edge types:

- `precedes` — straightforward chronological/causal follow-on
- `causes` — this scene's events directly produce the target scene
- `branches_from` — the target is one possible continuation among several
  (use multiple `branches_from` edges into different targets to represent
  a branch point)
- `mirrors` — no causal link, but deliberate structural/thematic echo
  (callbacks, parallel scenes)
- `resolves` — the target scene is what this scene's open tension pays off

Why typed DAG over the alternatives: linear sequence can't represent branch
points or thematic mirrors at all — it would have silently blocked scene
reuse later, which is exactly the retrofitting cost the original design
conversation worried about. Untyped graph (just "connected, somehow") is too
weak for the Story Engine to do anything useful with the connection — it
needs to know *why* two scenes are linked to decide how to traverse them. A
small fixed vocabulary of edge types, extensible if a universe needs a new
one, is the right amount of structure.

## How it operates

1. A scene's `conflict` should be specific enough to generate at least one
   shot (Cinematic Engine) without further invention.
2. Use `links` to make branch points explicit rather than letting the Story
   Engine infer narrative order from file order.
3. A scene with no outgoing `links` yet is fine — it just means the DAG is
   still being built outward from it.

## Worked example

`ChozenLand/scenes/scene-001-the-unfinished-field.yaml` →
(`precedes`) → `ChozenLand/scenes/scene-002-thend-makes-his-offer.yaml`
(linked back via `branches_from`) — the first real proof that scene-to-scene
traversal in this system works end-to-end.
