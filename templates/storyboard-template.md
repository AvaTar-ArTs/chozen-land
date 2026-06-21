# Storyboard (Story) Template

Copy `schemas/story.yaml` into your universe's `stories/` directory and
fill in:

```yaml
story_id:
title:
universe:
logline: >
  # Name the actual decision or tension at stake, not just a summary
  # of events.
scenes:              # Ordered list of scene_ids — a reading default,
                    # not the only valid traversal. The real structure
                    # lives in each scene's `links` (see scene-template.md).
status: >
  # How complete is this, honestly? A seed story that says it's a seed
  # is more useful than a falsely-final one.
```

A storyboard in this system is the Story Engine's output: which scenes, in
what relation — not yet camera-level detail (that's `shot-template.md`).
See `engines/story-engine.md`.

Filled-in example: `ChozenLand/stories/the-unfinished-field.yaml`.
