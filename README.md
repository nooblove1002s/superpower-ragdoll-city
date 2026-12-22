# Superpower Ragdoll City

A superhero sandbox project with a Roblox/Luau track and a separate browser-playable prototype.

## Play in a browser

The browser prototype is published with GitHub Pages:

**https://nooblove1002s.github.io/superpower-ragdoll-city/**

It is an early 3D city slice designed for desktop and mobile browsers. On mobile, use the on-screen joystick, Jump, Pulse, and Talk controls. On desktop, use WASD or arrow keys, Space to jump, E to talk, and Q for Pulse. Walk near a citizen to open a conversation. The dialogue window can be dragged by its header.

## Browser prototype status

- Three-dimensional modern American downtown block with four multi-storey buildings.
- Office, apartment, hotel, and shopping architecture with window grids, signs, roof equipment, and sample furnishings.
- Roads, sidewalks, civic plaza, fountain, trees, benches, and street lighting.
- Twelve citizens with distinct names/roles, proximity conversations, randomized replies, and simple ambient movement.
- Mobile touch joystick and action buttons, desktop keyboard controls, and draggable dialogue panel.
- Pulse currently provides a visual ability effect only; it is not a combat or destruction system yet.

This is an early playable prototype, not the finished full game. It has not been tested across a range of real devices, and its procedural character/building models are placeholders that will be refined.

## Roblox project

The `src/` folder remains the separate Roblox Studio / Rojo Luau project.

### Tooling

- Roblox Studio
- [Rojo](https://rojo.space/) for syncing source files into Studio
- Luau

### Project layout

- `src/server` — server-owned setup, procedural Roblox city generation, NPCs, and gameplay systems
- `src/client` — player controls and client interface
- `src/shared` — configuration and shared modules

## Design direction

- Modern, believable American city; no cyberpunk/neon aesthetic.
- Buildings should have real floors and furnished interiors, not empty shells.
- NPCs and summoned characters must actually spawn and behave.
- PC and mobile controls are both required.
- Destruction must be material-aware and performance-conscious.
- Do not mark a feature complete until it has been tested in its target runtime.
