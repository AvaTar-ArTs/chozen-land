# Changelog

All notable changes to the Chozen repository, newest first. Dates reflect
the commit date (this repo's full history currently sits on 2026-06-21).

## 2026-06-21

### Added — Architecture completion: schemas, engines, templates
Closed every gap listed below, using Chozen Land (The Inkweld) as the
worked example throughout:
- **4 missing schemas written**: `schemas/relationship.yaml`,
  `schemas/lore.yaml`, `schemas/story.yaml`, `schemas/shot.yaml` — all 7
  entity types now have a schema.
- **Scene-linking design question resolved**: `schemas/scene.yaml` gained a
  `links` field (typed DAG edges: `precedes`, `causes`, `branches_from`,
  `mirrors`, `resolves`). Documented in `engines/scene-graph.md`, with the
  rationale for typed-DAG over linear-sequence or untyped-graph.
- **All 8 `engines/*.md` written**: `discovery-engine.md`,
  `universe-forge.md`, `character-forge.md`, `relationship-graph.md`,
  `lore-engine.md`, `scene-graph.md`, `story-engine.md`,
  `cinematic-engine.md` — each documents takes/produces/how-it-operates,
  grounded in the existing ontology docs, with a worked-example pointer
  into `ChozenLand/`.
- **All 7 `templates/*.md` written**: fill-in-the-blank authoring guides
  per entity type, each pointing at its `engines/` spec and a filled-in
  `ChozenLand/` example.
- **Chozen Land extended to prove the pipeline end-to-end**: added a second
  scene (`ChozenLand/scenes/scene-002-thend-makes-his-offer.yaml`) linked
  from the first via `precedes`/`branches_from` — the first real proof
  that scene-to-scene traversal works — plus a first
  `schemas/shot.yaml` instance (`ChozenLand/shots/shot-001-grass-figures-turn.yaml`),
  extending the worked example through the Cinematic Engine stage.

### Added — Chozen Land: The Inkweld (`0b8e9b2`)
The system's founding universe, and the first fully end-to-end populated
universe instance in the repo (Universe → 3 Characters → 1 Relationship → 1
Lore entry → 1 Scene → 1 Story), closing the gap the architecture review had
flagged: no concrete example proving the pipeline works.
- `ChozenLand/universe/universe.yaml` — The Inkweld: a metaphysical
  origin-world where nothing is real until it has been Witnessed twice.
- `ChozenLand/characters/` — Askara (the First Draft, Unfinished
  Creator-God), Thend (the Last Page, death-as-editor), Nova-Null (the
  Witness Made Flesh).
- `ChozenLand/relationships/askara-thend.yaml` — their founding rivalrous
  co-dependency (creator vs. closer).
- `ChozenLand/lore/the-choosing.yaml` — the cosmological law of Witnessing
  and Greying.
- `ChozenLand/scenes/scene-001-the-unfinished-field.yaml` and
  `ChozenLand/stories/the-unfinished-field.yaml` — the opening scene/story
  pairing.
- `ChozenLand/canon/truths.md` and `ChozenLand/context/creator-intent.md`.

### Changed — Rebrand comic content to avatararts.org (`43fdbac`)
Replaced placeholder branding (`QuantumForgeLabs` / `QuantumAuTomAiTon`)
with the correct brand, `avatararts.org`, across all 13 files in the
`comic/top-5-seo-analytics-showcase/` pack.

### Added — QuantumForgeLabs top-5-seo-analytics-showcase comic pack (`a7853f3`)
Source, analysis, character sheet, storyboard, and per-page generation
prompts for an 8-page-plus-cover SEO analytics infographic comic
(`comic/top-5-seo-analytics-showcase/`). Later rebranded — see above.

### Fixed — Untrack `templates/.DS_Store` (`7a3e8fa`)
Caught by a follow-up repo health check; this file predated the `.gitignore`
update below and had slipped through.

### Fixed — Repo cleanup: drop zip archives, `.DS_Store`, and `Comicfy.ai` (`3bc039e`)
A prior `git add .` had swept in unrelated content. This commit:
- Untracked 7 zip archives (`agents.zip`, `Chozen_Evolution_Pack.zip`,
  `chozen-Land.zip`, `chozen-evolution.zip`, `chozen.zip`, `plugins.zip`,
  `skills.zip`) — `plugins.zip` (76MB) and `skills.zip` (17MB) were most of
  the repo's bloat.
- Untracked root and `Chozen_Evolution_Pack/` `.DS_Store` files.
- Untracked `Comicfy.ai` — an unrelated nested project that had been
  committed as a bare gitlink with no `.gitmodules` entry.
- Expanded `.gitignore` with `*.zip`, `.DS_Store`, `Comicfy.ai/`.

Files stayed on disk, untracked — git history was separately rewritten
(`git filter-repo --strip-blobs-bigger-than 1M`) and force-pushed, shrinking
`.git` from 102MB to 680K.

### Added — Initial commit (`22d3a6b`)
Repo content as it stood before cleanup: the Chozen architecture docs,
`Chozen_Evolution_Pack/` (TrashCats / HeartBreak Alley universe), schemas,
bootstrap script, and the zip archives later removed above.

### Added — Chozen Ontology, Philosophy, Core, and architecture docs
(`c49faa7`, `986e870`, `fb985ef`, `3ba0ddb`, `6793099`, `ea7bf28`)
The foundational philosophy layer: `docs/CHOZEN_ONTOLOGY.md`,
`docs/CHOZEN_PHILOSOPHY.md`, `docs/CHOZEN_CORE.md`, `docs/VISION.md`,
`docs/ARCHITECTURE.md`, `SKILL.md`, `workflow.md` — establishing the
Universe → Character → Relationship → Lore → Scene → Story → Output truth
hierarchy and the eight-domain ontology (Context, Meaning, Canon, Graph,
Narrative, Artifacts, Intelligence, Evolution).

### Added — First commits (`12e56e6`, `ae2a41c`)
Repo bootstrap.

---

## Known gaps (not yet addressed)

- All 8 `exports/*.md` files (per-render-target specs: comic, manga, anime,
  sora, veo, kling, music-video, visual-novel) are still empty — the
  pipeline produces shots, but nothing yet documents how a shot becomes a
  specific output format.
- All 7 `presets/*.md` files (avatararts, ichotaku, mythology, music-video,
  suno-narrative, anime-opening, trailer) are still empty.
- All 5 `references/*.md` files (camera-language, emotional-beats,
  genre-systems, narrative-archetypes, visual-language) are still empty —
  these are meant to be shared reference libraries other engines pull
  from, not yet populated.
- No actual code/automation implements any engine — every `engines/*.md`
  file is a written spec for a human (or an agent) to follow by hand, not
  a runnable pipeline stage.
- Only one universe (`ChozenLand/`) currently uses the full schema set
  end-to-end; `Chozen_Evolution_Pack/` (TrashCats/HeartBreak Alley)
  predates these schemas and still uses single-field stubs.

## Resolved gaps

- ~~4 of 7 entity schemas missing~~ — all 7 (`universe`, `character`,
  `relationship`, `lore`, `scene`, `story`, `shot`) now exist in `schemas/`.
- ~~All 8 `engines/*.md` files empty~~ — all 8 now have written specs.
- ~~All 7 `templates/*.md` files empty~~ — all 7 now have authoring guides.
- ~~Scene Graph linking model undecided~~ — resolved as typed DAG edges;
  see `engines/scene-graph.md`.
