#!/usr/bin/env bash

set -Eeuo pipefail

ROOT="/Users/steven/github/chozen"

echo "🚀 Creating Chozen..."

mkdir -p "$ROOT"

dirs=(
  engines
  presets
  templates
  references
  exports
  examples
  schemas
  docs
  workflows
  assets
  tests
)

for dir in "${dirs[@]}"; do
  mkdir -p "$ROOT/$dir"
done

cat > "$ROOT/README.md" <<'EOF'
# CHOZEN

Build worlds.
Forge stories.
Create realities.

Chozen is a Narrative Reality Engine.

Core Pipeline:

Discovery
→ Universe
→ Characters
→ Relationships
→ Lore
→ Scenes
→ Stories
→ Cinematics
→ Exports
EOF

cat > "$ROOT/SKILL.md" <<'EOF'
# Chozen

Narrative Reality Engine

Truth Hierarchy:

Universe
→ Character
→ Relationship
→ Lore
→ Scene
→ Story
→ Output

Outputs are render targets.

Scenes are the source of truth.
EOF

cat > "$ROOT/workflow.md" <<'EOF'
Input
 ↓
Discovery Engine
 ↓
Universe Forge
 ↓
Character Forge
 ↓
Relationship Graph
 ↓
Lore Engine
 ↓
Scene Graph
 ↓
Story Engine
 ↓
Cinematic Engine
 ↓
Export Systems
EOF

touch \
"$ROOT/engines/discovery-engine.md" \
"$ROOT/engines/universe-forge.md" \
"$ROOT/engines/character-forge.md" \
"$ROOT/engines/relationship-graph.md" \
"$ROOT/engines/lore-engine.md" \
"$ROOT/engines/scene-graph.md" \
"$ROOT/engines/story-engine.md" \
"$ROOT/engines/cinematic-engine.md"

touch \
"$ROOT/presets/avatararts.md" \
"$ROOT/presets/ichotaku.md" \
"$ROOT/presets/suno-narrative.md" \
"$ROOT/presets/music-video.md" \
"$ROOT/presets/anime-opening.md" \
"$ROOT/presets/trailer.md" \
"$ROOT/presets/mythology.md"

touch \
"$ROOT/templates/universe-template.md" \
"$ROOT/templates/character-template.md" \
"$ROOT/templates/relationship-template.md" \
"$ROOT/templates/lore-template.md" \
"$ROOT/templates/scene-template.md" \
"$ROOT/templates/storyboard-template.md" \
"$ROOT/templates/shot-template.md"

touch \
"$ROOT/references/narrative-archetypes.md" \
"$ROOT/references/emotional-beats.md" \
"$ROOT/references/visual-language.md" \
"$ROOT/references/camera-language.md" \
"$ROOT/references/genre-systems.md"

touch \
"$ROOT/exports/comic.md" \
"$ROOT/exports/manga.md" \
"$ROOT/exports/anime.md" \
"$ROOT/exports/visual-novel.md" \
"$ROOT/exports/music-video.md" \
"$ROOT/exports/sora.md" \
"$ROOT/exports/veo.md" \
"$ROOT/exports/kling.md"

cat > "$ROOT/.gitignore" <<'EOF'
__pycache__/
*.pyc
.env
generated/
output/
renders/
EOF

echo
echo "✅ Chozen created"
echo "$ROOT"