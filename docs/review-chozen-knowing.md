# Review: chozen-knowing.json (design conversation)

`chozen-knowing.json` is a single exported ChatGPT conversation ("Baoyu-comic Knowledge
Creator", 199 nodes) — not code. It's the design discussion that produced this repo's
architecture. This is an architecture critique of what it proposes, checked against what
actually exists in `~/github/chozen` today.

## What happened in the conversation

1. Started from `baoyu-comic` (JimLiu's knowledge-comic skill): `Topic → Analysis →
   Characters → Storyboard → Prompts → Images`.
2. Pivoted to "ichoTaKu/AvaTarArTs": character-centric IP generation (stickers, merch,
   trading cards) — abandoned almost immediately.
3. Pivoted again to "Sora-style video": scene/shot-centric cinematic generation.
4. Synthesized into a 10-layer stack (Myth → World → Character → Relationship → Lore →
   Narrative → Scene → Storyboard → Shot → Cinematic), then collapsed that into the
   8-stage pipeline now in `SKILL.md`: `Universe → Character → Relationship → Lore →
   Scene → Story → Output`.
5. Named it "Chozen", generated a bootstrap script, ran it, hit one error
   (`engines,: command not found` — a stray comma in a bash array), re-ran successfully.
6. Conversation continues into an unrelated "Integrated Evolution" proposal (`canon/`,
   `artifacts/`, `context/`, `visuals/`, `evolution/` top-level dirs, TrashCats-specific
   content) and cuts off mid-message, unfinished.

## Architecture assessment

**The core insight is sound and worth keeping**: separating *narrative truth* (universe,
character, relationship, lore, scene) from *render targets* (comic, video, music video) is
the right call. It's the one idea that survived all three pivots, which is a good signal —
it's load-bearing, not a one-off riff. `docs/VISION.md`'s line "Artifacts render truth;
canon is truth" is the clearest statement of it and should anchor any future work.

**Weaknesses in the proposed design itself:**

- **No actual data model for "scene" as the stated center of gravity.** The chat repeatedly
  asserts "everything derives from scenes" but `schemas/scene.yaml` is 8 untyped keys
  (`scene_id, title, emotion, location, characters, conflict, story_purpose,
  visual_language`) with no relationships to character/lore schemas, no validation, no
  notion of how a scene becomes a shot list. For a system whose whole pitch is "scene graph
  as source of truth," the graph part doesn't exist yet — there's no schema field linking a
  scene to other scenes (sequence, causality) or to the relationship graph.
- **Three incompatible north stars never got reconciled.** Character-as-IP (merch/stickers),
  knowledge-comics, and cinematic/Sora generation have different unit economics and
  different required data (IP licensing metadata vs. shot/camera metadata vs. pedagogical
  structure). The current `SKILL.md` pipeline is generic enough to gesture at all three, but
  that genericness is also why every engine/template file is empty — there's no concrete
  enough spec to write content against until one of these is picked as primary.
- **Output fan-out is asserted, not designed.** "One scene → comic, anime, film, music
  video" is repeated across multiple pivots but no turn actually specifies the
  transformation logic from a scene object to, e.g., a Kling-ready shot prompt vs. a comic
  page layout. `exports/` having 8 empty stub files (`sora.md`, `veo.md`, `kling.md`, etc.)
  reflects this directly — they're named but not specified.
- **"Integrated Evolution" tail is scope creep that contradicts the architecture it's
  bolted onto.** `canon/`, `artifacts/`, `context/`, `visuals/` would sit awkwardly next to
  `engines/`, `presets/`, `templates/` — two different organizing principles (pipeline
  stages vs. content categories) proposed in the same conversation without resolving how
  they nest. This part never landed in the repo, correctly — it reads as an unfinished
  tangent, not a decision.

## Drift between the conversation and the actual repo

The bootstrap script's output matches the repo's `engines/`, `presets/`, `templates/`,
`references/`, `exports/` exactly — that part synced cleanly. But:

- **Every engine and template file is 0 bytes.** `engines/*.md` (8 files) and
  `templates/*.md` (7 files) were created by the bootstrap script as empty placeholders and
  never filled in. The conversation never actually wrote engine logic or template content —
  it only ever produced directory-structure diagrams. So the repo currently has a skeleton
  with no organs.
- **`schemas/` only covers 3 of 7 entity types.** `character.yaml`, `scene.yaml`,
  `universe.yaml` exist; `relationship`, `lore`, `story`, and `shot` schemas (all named in
  the pipeline and all have a corresponding `templates/*-template.md`) are missing.
- **All instance-data directories are empty**: `canon/`, `characters/`, `lore/`,
  `relationships/`, `scenes/`, `shots/`, `stories/`, `universe/`, `projects/`, `assets/`,
  `examples/`, `tests/`, `workflows/`. No universe, character, or scene has actually been
  created with this system yet — there is no end-to-end example proving the pipeline works.
- **`docs/ARCHITECTURE.md` and `docs/VISION.md` are 21 and 7 lines** — they restate the
  pipeline diagram and the truth/artifact distinction, but don't document the schemas,
  the engine contracts (what does `character-forge.md` actually take as input/output?), or
  how `Story Engine` differs operationally from `Scene Graph`.

## Bottom line

The conversation is useful as a record of *why* the truth-hierarchy concept exists and as
a naming/scaffolding source — that part transferred faithfully into the repo. It is not
useful as an implementation spec: no engine, template, or export file has real content, and
3 of 7 schemas don't exist. Before adding more scaffolding (the "Integrated Evolution" tail
in particular), the highest-leverage next step is picking one engine — `scene-graph.md` is
the natural choice since it's the stated center — and writing one real, populated example
through the full pipeline (one universe → one character → one scene → one output) to test
whether the 7-stage truth hierarchy actually holds up against concrete content.
