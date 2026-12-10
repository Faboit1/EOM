# EOM: MCP Director client image for Pterodactyl

The public build of the Pterodactyl image that runs Minecraft (Fabric) with the MCP Director mod on a virtual
screen with software OpenGL, for a machine with no GPU. Pterodactyl pulls it without a login:

```
ghcr.io/faboit1/eom:latest
```

- `Dockerfile`: the image (Pterodactyl's Java 25 image plus Xvfb, Mesa llvmpipe, ffmpeg and portablemc).
- `director-start`: the egg's startup: downloads the modpack, mods and packs, picks the player, starts the virtual
  screen(s) and the game(s), and writes each game's MCP link (with its key) to `remote-url.txt`
  (`remote-url-2.txt`, ... with `GAMES` above 1). Keys and links never go to the console.
  With several games, typing `restart <k>` in the console restarts game k alone (a frozen one is killed after 20 s),
  after saving its thread dump to `logs/threads-<time>.txt`; `dump <k>` saves one without restarting.
  `SKIP_MODS` (default `fastquit`) leaves modpack mods out; FastQuit could hang a game when it closed a Flashback
  replay. A mod taken off the list comes back on the next start.
- `.github/workflows/image.yml`: builds and publishes the image on every change to those two files.

The egg, its full documentation and the MCP Director mod live in the main project, `tools/pterodactyl` and
`tools/mcp-director`. These two files are copies of `tools/pterodactyl/Dockerfile` and
`tools/pterodactyl/director-start` there (only the image's source label differs).
