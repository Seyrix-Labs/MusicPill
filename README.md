# Music Pill

A small floating music widget for Windows. Music Pill reads playback information from Windows media sessions and shows the current track in a compact pill on your desktop.

## Features

- Album artwork, track title, artist, and playback status
- Elapsed and total track time when the media session provides timeline data
- Play/pause, previous, and next controls when supported by the player
- Automatic scrolling for long track titles
- Dragging, edge and corner resizing, and a collapsed state when no media is active
- Appearance and behavior settings, including opacity, artwork, text size, roundness, always-on-top, and position lock
- Optional launch at Windows sign-in

Media controls depend on the player exposing a Windows System Media Transport Controls session. Some apps may provide only part of the track information or controls.

## Build

The included build script targets Windows and invokes the .NET Framework C# compiler directly. It expects the framework compiler and Windows metadata files at their standard paths.

1. Open **Windows PowerShell** in the project folder.
2. Run:

   ```powershell
   .\Build.ps1
   ```

3. Start `MusicPillWidget.exe` from the project folder.

If the build reports missing compiler or metadata files, install or repair the Windows .NET Framework developer tools and use a Windows SDK that provides the Windows metadata files referenced in `Build.ps1`.

## Use

- Drag the pill to move it.
- Drag an edge or corner to resize it while media is active.
- Right-click the pill to open **Settings**, toggle position lock or always-on-top, or quit.
- In Settings, adjust the layout and appearance. Changes are applied live.

When no active media session is available, the widget collapses to a small music-note pill. Start or resume media in a supported app to show track details.

## Settings and logs

The app stores its settings and error log under:

```text
%LOCALAPPDATA%\MusicPillWidget\
```

Settings are saved in `settings.json`; errors are appended to `error.log`.
