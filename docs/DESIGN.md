# Design and scope

Status: early development, not a released addon.

## Landscape
- [Building Culler](https://github.com/Norpyx-Godot/godot-building-culler) hides upper floors and culls physics and processing.
- [Room Reveal 3D](https://shapita.itch.io/room-reveal-3d) already offers runtime room/floor visibility and facade handling.
- [Home Builder](https://godotengine.org/asset-library/asset/5198) focuses on editor-time building authoring.

Our proposed focus is a small MIT-licensed runtime library for persistent simulations: visibility changes must not disable collisions, navigation or gameplay processing. Demand and adoption remain unverified.

## MVP
- Explicit floor IDs, including basements.
- Multiple independent buildings.
- Visibility-only floor switching, exterior restoration.
- No dependencies or required player controller.
- Demo and automated regression tests before release.

Later: room volumes, transition priorities, optional fading and navigation links. No procedural building generation in MVP.

## Acceptance
Verify upper floor hiding, exterior restoration, independent buildings, unchanged collision and processing, and invalid floor IDs. Test with Godot 4 before claiming compatibility.
