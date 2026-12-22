# Superpower Ragdoll City

A Roblox superhero and supervillain physics sandbox built with Luau.

## Development status

This repository currently contains the initial project scaffold. The first milestone is a reliable, testable foundation—not a claim that the full game is finished.

## Tooling

- Roblox Studio
- [Rojo](https://rojo.space/) for syncing source files into Studio
- Luau

## Project layout

- `src/server` — server-owned setup and gameplay systems
- `src/client` — player controls and client interface
- `src/shared` — configuration and shared modules

## First milestone

1. Establish shared configuration and remote-event folders.
2. Add a basic, server-controlled NPC/character spawning pipeline.
3. Build a grounded modern city block and reusable multi-floor building modules.
4. Add NPC routines, dialogue, summoning, combat, and destruction in independently testable stages.

## Important design rules

- Modern, believable American city; no cyberpunk/neon aesthetic.
- Buildings must have real floors and furnished interiors, not empty shells.
- NPCs and summoned characters must actually spawn and behave.
- PC and mobile controls are both required.
- Destruction must be material-aware and performance-conscious.
- Do not mark a feature complete until it has been tested in Roblox Studio.
