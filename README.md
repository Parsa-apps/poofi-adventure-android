# ماجراهای پوفی | Poofi Adventure

Persian-first offline virtual pet for children. Original rabbit character, care loop, star hunt, unlockable outfits and locally saved progress.

## Build
JDK 17, Gradle 8.9, Android SDK 35. Run `gradle assembleDebug testDebugUnitTest`. No wrapper included yet. No runtime network permission, advertising, tracking or purchases.

## Release gates
Device testing, accessibility, original asset/name clearance, parent-gated billing, Bazaar/Myket policy review and signed release. Prototype is not store-ready.

## v0.3.0
World navigation, garden color quiz, bedroom rest, reusable unlocked outfit, touch reaction and gentle idle animation, optional sound effects, parent information/settings. CI setup changed to use runner SDK. Build verification pending.

## v0.4.0
Memory matching game, persistent XP/levels and achievement album, blink/sleep animation, feeding reaction, scrollable world menu, named Android constants and quality-report artifacts. Verification pending.

## v0.5.0 — Character integration foundation
Optional offline character selector and bitmap renderer. The original Fandoqi artwork is intentionally NOT copied into this public repository from the private source project. Once authorized for this repository, place the original WebP at `app/src/main/assets/characters/fandoqi.webp`. Until then the selector offers Poofi and displays an availability notice. Existing progress is shared; no network access is needed. Build verification pending.

## Original character integration
Owner authorized copying the original squirrel WebP into this public repository. Asset blob matches source exactly. Fandoqi is the default for new players, while existing character selection is retained. The source project remains private. Fandoqi-specific outfit rendering and device testing remain pending.

## v0.6.0 — Treasure adventure
Four sequential quests, persistent quest progress, one-time star/XP rewards, direct navigation to activities and explicit Poofi-only outfit purchase. Version 0.5.0 CI passed; 0.6.0 verification pending.

## v0.7.0 — Creative world
Private single-slot painting save/load, six colors, two brush sizes, undo for current strokes, three kitchen food choices, illustrated room backgrounds. No storage permissions or network access. v0.6.0 CI passed; v0.7.0 verification pending. Painting device UX and rotation testing remain pending.

## v0.8.0 — Island explorer
Branded welcome using original Fandoqi artwork, illustrated interactive island with six native destination buttons, accessible activity list, and three local painting slots (first slot preserves previous saved painting). v0.7.0 CI passed; v0.8.0 verification pending. Small-screen layout and painting UX require device tests.
