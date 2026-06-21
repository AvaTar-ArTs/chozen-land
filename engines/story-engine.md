# Story Engine

Takes: a connected set of `schemas/scene.yaml` instances (the Scene Graph).

Produces: one `schemas/story.yaml` instance — `story_id`, `title`,
`universe`, `logline`, `scenes`, `status`.

## How it operates

1. `scenes` is an ordered list, but order here is a *reading default*, not
   the only valid traversal — the actual structure lives in each scene's
   `links`. A branching story can list scenes in one canonical order while
   the underlying DAG supports others.
2. `logline` should name the actual decision or tension at stake (see
   `ChozenLand/stories/the-unfinished-field.yaml`'s logline: "decide whether
   becoming finished is a kind of death or the only way to finally be
   real") — not just summarize events.
3. `status` should say honestly how complete the story is. A story doesn't
   need every scene drafted to exist as a story — per
   `docs/CHOZEN_PHILOSOPHY.md`'s "Evolution Is Continuous," a seed story
   that's explicit about being a seed is more useful than a falsely-final
   one.
4. Hand off to the Cinematic Engine one scene (or the whole graph) at a
   time — the Story Engine's job ends at "which scenes, in what relation,"
   not "what does the camera do."

## Worked example

`ChozenLand/stories/the-unfinished-field.yaml` — `status` explicitly says
"seed — two linked scenes, pipeline test case proving scene-to-scene
traversal," because it is one, and pretending otherwise would violate
"Truth Before Generation" at the story level.
