# Universe Forge

Takes: Context + Meaning from the Discovery Engine.

Produces: one `schemas/universe.yaml` instance — `name`, `themes`,
`history`, `technology`, `magic`, `cultures`, `locations`.

## How it operates

1. Name the universe before fleshing it out. A strong name (The Inkweld,
   not "Untitled Cosmology Project") shapes everything written after it.
2. `themes` should be the load-bearing ideas from Meaning, restated as
   universe-scoped claims (e.g. "what becomes real only by being
   witnessed," not just "witnessing").
3. `history`, `technology`, `magic`, `cultures`, `locations` can be partial
   at first — the Universe Forge doesn't need to fully world-build before
   handing off. Character Forge and Lore Engine will pull it forward.
4. A universe with no internal rule for *why things happen the way they do*
   (its "magic" or governing law, even in a hard-sci-fi setting) tends to
   produce characters with no real stakes. Don't skip this field.

## Worked example

`ChozenLand/universe/universe.yaml` — The Inkweld. Its `magic` field (the
Choosing) *is* the universe's central conflict generator: every character
forged afterward inherits the stakes of "what happens if I'm not Witnessed."
