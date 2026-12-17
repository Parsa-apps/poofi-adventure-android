# Fandoqi World 3D — production roadmap
Godot 4.5.1, Android, offline-first, Persian-first, child-friendly. Existing Java and Unity projects remain intact.
No phase is complete solely because CI passes.
| Phase | Deliverable | Acceptance gate |
|---|---|---|
| 1 | Modular architecture, versioned saves, CI | Script checks, signed APK, save roundtrip |
| 2 | Original mascot and companion art | In-engine visual review, rig and animation clips |
| 3 | Island environment | Navigable terrain, coherent art, collision checks |
| 4 | Mobile movement and camera | Touch playtest, stable camera, animation transitions |
| 5 | Story and quests | Complete multi-stage quest loop |
| 6 | Home, garden, cooking, companion | Persistent interactions |
| 7 | Persian menus and accessibility | RTL, safe areas, multiple aspect ratios |
| 8 | Audio and VFX | Licensed/original audio, volume controls |
| 9 | Performance and QA | Device tests, target 30 FPS on agreed baseline |
| 10 | Release preparation | Signed release APK/AAB, store assets, privacy review |
## Status
Phase 1 started. Prototype APK previously built and user tested. Visual pass committed but not yet accepted. All other gates pending.
Release signing requires owner-controlled persistent key; debug signing is not release signing.

## Development policy
Routine implementation, art direction, refactoring and debug builds proceed without per-phase owner approval. Preserve existing projects and verify CI before handing off builds. Owner review is required for commercial publication, spending, or release signing credentials. Report incomplete acceptance gates honestly.
