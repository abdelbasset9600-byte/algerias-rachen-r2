# Algerias Rachen R2 v1.0.0 Preview — Runtime Requirements

## Required

- Windows 10 or Windows 11, 64-bit.
- An x64 processor with AVX2 support.
- A Direct3D 12 graphics adapter and current driver that expose Shader Model 6.6 or later and Mesh Shader Tier 1.
- .NET Framework 4.x for the Windows Forms launcher.
- A complete local Xbox Series X|S game folder, including the title executable and all required data and title DLL files. The selected executable must remain inside that folder.

## Strongly recommended

- A discrete GPU with substantial video memory and ample system RAM.
- Upstream notes describe a selected test run on a system with 64 GB of RAM and a 24 GB RX 7900 XTX; that run used around 10.5 GB of VRAM and about 30 GB of private memory. These figures are observations from one limited scene, not a verified minimum or maximum for other games.
- Keep enough free disk space for shader/pipeline cache and save data. The default locations are `%LOCALAPPDATA%\RachenR2\cache` and `%LOCALAPPDATA%\RachenR2\data`.

## Important compatibility note

The development PC's Vega 7 adapter was previously reported as Mesh Shader Tier 0, which does not satisfy the Mesh Shader Tier 1 requirement. A separate test PC should be checked for both Shader Model 6.6 and Mesh Shader Tier 1 before use. The Series S profile may reduce the console memory profile, but it does not lower the PC GPU feature requirements or guarantee a playable frame rate.

No firmware, console keys, or game files are supplied with either folder.
