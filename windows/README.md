# Windows

## vimnav (vim-like navigation)

Run from the repo root in PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File windows\installVimNav.ps1
```

It installs AutoHotkey v2 (winget, asks for UAC), adds `windows/vimnav.ahk` to Startup and starts it.
Re-run any time; after editing `vimnav.ahk`, run it again (or Reload from its tray icon).

Every window starts in insert mode (typing works as usual); `F1` switches it to normal mode, `i`/`Esc`/`F1` or clicking into it goes back. Each window remembers its own mode.
Keys: `h`/`j`/`k`/`l` move a point (shown as the animated `dororo/dororo-alt.ani` cursor, set by `DotCursor`) by 1% of the window and `H`/`J`/`K`/`L` by 10%, `d`/`u` scroll at that point, `o` clicks it (staying in normal mode), `O` right clicks it, `Ctrl+F1` turns it all off/on.
Only these keys are taken in normal mode; other shortcuts keep working.
Skip apps by adding them to `ExcludeExe` at the top of `vimnav.ahk`.

## Windows Terminal

Links the Terminal's `settings.json` to `windows/terminal/settings.json`:

```powershell
powershell -ExecutionPolicy Bypass -File windows\installTerminal.ps1
```

The old file is moved to `settings.json.bak.<date>` first. A symlink needs Developer Mode or an admin shell; without it the file is copied, so changes made in Terminal won't reach the repo.

What's in it: Pixegami colours, `Alt+Shift+J`/`L` split down/right, `Alt+J`/`K` move between panes, `Ctrl+C`/`V` copy/paste, opens maximized, and
`"firstWindowPreference": "persistedLayoutAndContent"`, which reopens the last session (tabs, panes and their text) every time Terminal starts, even after a restart.
For a fresh window each time, set it to `"defaultProfile"` (or `"persistedLayout"` to keep only tabs and panes).

## Dororo cursors

Use the cursor set in `dororo/` (public domain, see `dororo/readme.txt`) as the mouse cursor:

```powershell
powershell -ExecutionPolicy Bypass -File windows\installCursor.ps1
```

It copies the cursors to `%LOCALAPPDATA%\Cursors\dororo`, sets them for every role and adds a "Dororo" scheme to the Mouse pointer settings, where the default scheme switches back.
