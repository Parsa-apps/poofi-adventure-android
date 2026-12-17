# Fandoqi World 3D — vertical slice
Separate Unity 6 prototype; legacy Android app remains intact.
Open unity3d in Unity Hub with Unity 6000.0. Use menu Fandoqi > Create prototype scene, then Play. Install Android Build Support to build on device. The scene generator creates actual 3D geometry, colliders, camera, lighting, a player and collectible stars. WASD/arrows or on-screen joystick; jump button. All art is procedural placeholder, not the original rigged Fandoqi mascot. No purchases, networking or analytics. This project has not been opened or compiled in Unity yet.
MVP: explore island, collect 10 stars, return to home marker, save progress. Final mascot requires a modeled, textured and rigged mesh based on the existing original artwork; preserve visual identity. Target low-end Android, 30 fps minimum after profiling.
## Prototype update 2
Procedural foot and tail animation, head bob, garden with three persistent growth stages, touch-loss recovery, island boundary recovery, and Android build menu. Generate scene again before building. Android SDK/NDK/JDK and Unity editor are required. No editor or device verification yet. HUD remains English; final Persian RTL interface and rigged mascot pending.

## Prototype update 3
Open-roof house with furniture and enter/exit interaction, procedural Poofi companion with greeting, four-minute day/night lighting cycle. Regenerate the scene in Unity. Editor and device verification still pending. No rigged assets or Persian UI yet.

## Android CI
Manually run Unity 3D Android in Actions after configuring the Unity Personal license secrets UNITY_LICENSE, UNITY_EMAIL and UNITY_PASSWORD via GitHub Settings. See https://game.ci/docs/github/activation/. Do not commit credentials. The build regenerates the prototype scene and uploads APK output. Unity build is unverified until the first successful workflow. Legacy Android CI is independent.
