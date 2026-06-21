# Scene Template

Copy `schemas/scene.yaml` into your universe's `scenes/` directory and fill
in:

```yaml
scene_id:
title:
emotion:            # The feeling this scene should leave a reader with.
location:
characters:         # List of character names present.
conflict: >
  # Specific enough to generate at least one shot without further
  # invention.
story_purpose: >
  # What this scene does for the larger story — not just what happens
  # in it.
visual_language: >
  # Concrete imagery, renderable as-is.
links:
  # Typed DAG edges to other scenes. Omit if this scene has no outgoing
  # links yet.
  # - target: <scene_id>
  #   type: precedes | causes | branches_from | mirrors | resolves
```

See `engines/scene-graph.md` for the full edge-type rationale and the
resolved design decision on how scenes connect (typed DAG, not linear
sequence or untyped graph).

Filled-in examples: `ChozenLand/scenes/scene-001-the-unfinished-field.yaml`
→ `ChozenLand/scenes/scene-002-thend-makes-his-offer.yaml`.
