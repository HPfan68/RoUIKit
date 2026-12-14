# RoUIKit
A small dependency-free Luau library for Roblox interfaces. Initial release candidate; Roblox Studio runtime testing is still required.

## Installation
Create a ModuleScript named `RoUIKit` in ReplicatedStorage and paste `src/init.lua` into it. Add a LocalScript to StarterPlayerScripts and paste `examples/Demo.client.lua`. Press Play.

## API
- `mount(parent)` creates a ScreenGui.
- `panel(parent, title)` creates a centered responsive panel with a vertical layout.
- `button(parent, label, callback)` creates an input-agnostic button using Activated.
- `progress(parent, initial)` returns a track and a setter accepting values from 0 to 1.
- `toast(gui, message, seconds)` displays a temporary message.

Destroy the ScreenGui to remove the interface. This is client-side UI only; validate purchases and gameplay actions on the server.

## Testing
In Studio, run the demo, click the button, verify progress and toast expiry, resize the viewport, and test touch and gamepad input using device emulation. Report failures with reproduction steps.

## License
MIT. See LICENSE.
