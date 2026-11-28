# Algerias Rachen R2 v1.0.0 Preview — Project Description

## Purpose

Algerias Rachen R2 is a Windows x64 research build intended to run selected Xbox Series X|S titles. The current release is a branded package around a derivative of the supplied VIctory-Belobug-AMD source, which is itself based on VIctory. It is not a new emulator implementation written from scratch, and it does not convert a console game into a native Windows game.

The runtime loads title x86-64 code in a Windows process, provides parts of the console system and graphics APIs, and translates Xbox graphics work to the host Direct3D 12 implementation. Compatibility is incomplete and specific to the title and build. The project must not be described as supporting every Series X|S game.

## What is included

The Program folder contains `Rachen-R2.exe` (the Windows launcher), `RachenCore.exe` (the emulator runtime), the original R icon, the GPL license, and notices. The launcher lets the user select a title executable and choose the Series S or Series X profile. It sets the cache and save-data directories under `%LOCALAPPDATA%\RachenR2` before starting the core.

The Source folder contains the corresponding source tree, the C# launcher source, icon generator, build script, documentation, license, and notices. Build it from a PowerShell prompt in that folder with:

```powershell
.\Build-Rachen-R2.ps1
```

The `Series S` and `Series X` selector chooses a console profile. It is not a resolution or graphics-quality control. Cache files are stored in `%LOCALAPPDATA%\RachenR2\cache`; saves and runtime data are stored in `%LOCALAPPDATA%\RachenR2\data`.

The game window title and the optional performance panel use the product label `Algerias Rachen R2`. The performance figures remain visible (FPS, frame time, and draw count). The original R icon is custom artwork; it does not include GTA VI branding or game assets.

## Compatibility and limits

The underlying engine is a work in progress. Some title shaders and graphics paths remain incomplete; ray tracing, HDR, and other rendering paths are not complete across titles. Results vary substantially by title, game build, driver, and GPU. A successful build only proves that the software compiled; it does not demonstrate that a game will render or remain stable.

The supplied upstream notes report about 19–22 FPS in selected scenes on high-end test hardware with ray tracing disabled. These are upstream observations from specific scenes and are not measurements of this Rachen R2 package or a performance guarantee.

## Game files and license

No game files, title DLLs, firmware, keys, or copyrighted game assets are included. The user must provide their own complete game folder. The inherited emulator source is GPL-3.0-or-later and retains its upstream attributions. The upstream asset-policy notice identifies `bcpack-tables.bin` as an exception to the main GPL license; its notice is preserved. See `LICENSE` and `NOTICE` before redistribution.
