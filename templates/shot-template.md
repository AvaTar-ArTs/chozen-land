# Shot Template

Copy `schemas/shot.yaml` into your universe's `shots/` directory and fill
in:

```yaml
shot_id:
scene_id:           # Which scene this shot belongs to.
type: >
  # e.g. "wide, slow push-in" — specific enough to hand to an image/video
  # generator or storyboard artist directly.
camera:
duration:
action: >
  # Break the scene's `conflict`/`visual_language` into this one
  # concrete, renderable unit — don't invent new content here.
dialogue: >
  # Lines belong at the shot level, not the scene level.
```

This is the last narrative-truth stage before Export Systems
(`exports/*.md`). Once a shot exists, exporting to any render target
shouldn't require touching Story/Scene/Lore again. See
`engines/cinematic-engine.md`.

Filled-in example: `ChozenLand/shots/shot-001-grass-figures-turn.yaml`.
