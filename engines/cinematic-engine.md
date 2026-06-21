# Cinematic Engine

Takes: a `schemas/story.yaml` instance plus the `schemas/scene.yaml`
instances it references.

Produces: one or more `schemas/shot.yaml` instances per scene — `shot_id`,
`scene_id`, `type`, `camera`, `duration`, `action`, `dialogue`.

## How it operates

1. A scene's `conflict` and `visual_language` fields should already contain
   most of what a shot needs — the Cinematic Engine's job is breaking that
   single description into one or more concrete, renderable units, not
   inventing new content.
2. `type` and `camera` should be specific enough to hand directly to an
   image/video generation prompt or a storyboard artist — "wide, slow
   push-in" is usable; "interesting shot" is not.
3. `dialogue` belongs at the shot level, not the scene level — a scene can
   imply a line is said somewhere within it without committing to which
   shot says it until the Cinematic Engine breaks it down.
4. This is the last narrative-truth stage before Export Systems. Once a
   shot exists, exporting to comic panels, video frames, or any other
   render target (per `docs/VISION.md`: "Exports are secondary. Narrative
   truth is primary.") should not require touching Story/Scene/Lore again.

## Worked example

`ChozenLand/shots/shot-001-grass-figures-turn.yaml` — derived directly from
`scenes/scene-001-the-unfinished-field.yaml`'s `conflict` and
`visual_language`, with the implied chorus dialogue assigned to this
specific shot.
