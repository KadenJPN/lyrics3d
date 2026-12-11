# Lyrics3D

Public distribution file for the Lyrics3D menu. The file here is what people load in-game.

**Keep `Lyrics3D.lua` here as the OBFUSCATED build** — never the readable source.
The readable, editable master lives in the private `lyrics3d-source` repo.

Loader (what you hand out / put in autoexec):

    loadstring(game:HttpGet("https://raw.githubusercontent.com/KadenJPN/lyrics3d/main/Lyrics3D.lua?v=" .. tick()))()

To update: edit the master, obfuscate it, then run `publish.ps1`. Everyone gets the
new version the next time they run the loader.
