# Algerias Rachen R2 v1.0.0 Preview — Development Progress

**Report date:** 2026-11-28  
**Build status:** Release core and Windows launcher compiled successfully on Windows x64.  
**Game validation status:** The latest branded build has not yet been tested with a game.

## Completed

1. Reviewed the supplied VIctory, VIctory-Belobug, xemu, Xenia, and Xenia VFS archives. VIctory-Belobug was selected as the base for Series X|S work; xemu targets the original Xbox and Xenia targets Xbox 360, so they are not Series X|S cores.
2. Prepared separate Source and Program folders. The Program folder contains a C# Windows launcher, the Rust runtime, the original R icon, and license notices. No game files are bundled.
3. Added a launcher with game-executable selection and Series S / Series X profile selection. It puts cache and save data under the user's Local AppData directory.
4. Reworked the launcher window to be resizable and DPI-aware. The Run and Close buttons stay anchored at the bottom when the window is resized; Enter activates Run.
5. Changed the game-window caption and performance-panel label to `Algerias Rachen R2`, while retaining FPS, frame-time, and draw-count reporting.
6. Built the release core and launcher. The launcher metadata reports version 1.0.0.0. The final core contains the updated window and panel labels.

## Reported game behavior before this UI/branding update

The user reported that loading and boot screens could appear, but gameplay entry produced a black screen; audio from the first mission was audible before the game exited. Later runs also showed very low rates around 1–2 FPS and long loading delays. Those symptoms remain unresolved. This update changes the launcher layout and product labels; it does not change the renderer's resolution or implement missing shader/game features.

## Known limitations

- Compatibility remains partial and title-dependent; there is no claim that all Xbox Series X|S games work.
- Some shaders and rendering features remain incomplete. Ray tracing and other graphics paths may be unavailable or incorrect.
- Upstream reports of roughly 19–22 FPS came from selected scenes on much stronger hardware, with ray tracing off. Those figures are not tests of this Rachen R2 build and are not a guarantee.
- The latest build was compiled and statically checked for the new labels, but it has not been launched with the user's game after the changes.

## Next validation steps

1. Use a PC that meets Shader Model 6.6 and Mesh Shader Tier 1, with sufficient RAM and VRAM.
2. Launch the updated `Rachen-R2.exe`, select the complete title folder's executable, and reproduce the first-mission transition.
3. Save the new console log and record whether the title window displays its first frame, how long it runs, and the last log lines before exit.
4. Diagnose the rendering or stability failure from that new run before attempting further graphics changes.
