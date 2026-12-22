# Superpower Ragdoll City

A Roblox superhero and supervillain physics sandbox built with Luau.

## Development status

The repository contains the initial project foundation plus a first procedural city-block pass. The generated city includes four distinct multi-storey buildings, exterior architectural details, furnished sample interiors, an elevator-shaft/cabin assembly, stair flights, roads, sidewalks, a civic plaza, street furniture, and twelve ambient citizens with dialogue prompts and basic wandering.

**Important:** this is source code committed to GitHub, not a published Roblox experience. The generated scene has not yet been run or visually tested in Roblox Studio. Some architecture and NPC behavior will need in-Studio adjustment after the first import.

## Tooling

- Roblox Studio
- [Rojo](https://rojo.space/) for syncing source files into Studio
- Luau

## Project layout

- `src/server` — server-owned setup, city generation, NPCs, and gameplay systems
- `src/client` — player controls and client interface
- `src/shared` — configuration and shared modules

## Current city pass

- Modern American downtown palette: concrete, glass, brick-like warm neutrals, wood, and muted metal.
- Four building types: office, apartment, hotel, and retail.
- Repeated floor bands, framed windows, roof parapets, rooftop HVAC, entrance canopies, storefront signs, and lobby furniture.
- Sample office desks with monitors, meeting furniture, apartment bed/sofa pieces, retail shelving, and lobby seating.
- Twelve talkable citizens with role/name attributes and low-frequency pathfinding wandering.
- No unverified catalog asset IDs are required for the generated geometry.

## Next milestones

1. Test and refine the generated city in Roblox Studio, including collision, scale, pathfinding, and visual quality.
2. Expand building interiors into distinct, complete floor layouts and improve elevator/stair navigation.
3. Add hero/villain summoning and character customization.
4. Wire server-authoritative combat, chargeable punches, ragdoll reactions, and non-graphic impact feedback.
5. Add material-aware environmental destruction and optimize for PC and mobile.

## Important design rules

- Modern, believable American city; no cyberpunk/neon aesthetic.
- Buildings should have real floors and furnished interiors, not empty shells.
- NPCs and summoned characters must actually spawn and behave.
- PC and mobile controls are both required.
- Destruction must be material-aware and performance-conscious.
- Do not mark a feature complete until it has been tested in Roblox Studio.
