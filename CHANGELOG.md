# Changelog

## 1.2.0

- New: SkyWave iWave, a portable music player. Carry it in your inventory and play internet
  radio through its speaker (others close by hear it) or headphones (only you). Put it on the
  ground and it plays on like a radio; anyone can operate it and pick it up.
- iWave: headphones on one ear only (L/R), and quieter during radio traffic with TFAR or ACRE.
- Radio window: new control bar with icons (previous and next station, on/off, random station,
  mute for me).
- Icons on the buttons of the radio window and the station manager.
- Station manager: select several stations with Ctrl or Shift + click to delete or switch them
  off together; long names no longer run into the genre column.
- New setting "Window design": Default (the new look), Legacy (the radio window up to 1.1, with
  an orange title bar) and Christmas, with a Santa hat, blinking fairy lights and light
  snowfall. Other mods can add their own designs (docs/designs.md).
- Station list: the station playing is shown in the design's colour; in Streamer Mode the
  stations that are not copyright-free are greyed out. No more tooltips on the stations.
- Shorter window titles and notifications without "SkyWave" in front.
- Smoother SkyWave logo in the title bar.
- New settings: allow the SkyWave iWave and its speaker range (server), mute other players'
  iWaves (player).
- The settings are now split into tabs: SkyWave, SkyWave Window, SkyWave Server, SkyWave
  Stations and SkyWave iWave.

## 1.1.1

- Fixed: the "SkyWave radio" scroll menu entry disappeared after a revive in some missions (e.g.
  Antistasi). It now comes back on its own.
- New server setting: radios switch off when the last player leaves the server (on by default).
- Players get a chat message when the server does not run SkyWave.
- The SkyWave version is shown when hovering over the radio window's title bar.
- Updated audio libraries for smoother playback, which helps against crackling when the game is
  under heavy load.
- Updated MP3 decoder with several decoding fixes.

## 1.1.0

- More default stations: 71 instead of 25.
- One consistent genre per station and a genre filter in the radio window.
- Servers can switch off single built-in stations (station manager, tab "Built-in").
- Backup addresses for own stations and custom URLs: several URLs separated by commas.
- Own volume per radio: untick "For everyone" next to the volume slider.
- Updated interface design.
- Track change messages show the station name: "SkyWave / <station> - Now playing / <title>".

## 1.0.0

First complete version.

**Streams and sound**
- Internet radio in vehicles and on placed radios: MP3, AAC, HE-AAC; Icecast/Shoutcast,
  `.m3u`/`.pls`, HLS (MPEG-TS, packed audio, fragmented MP4, AES-128). Automatic reconnect,
  fallback URLs.
- 3D audio with distance, direction, air absorption and muffling by closed vehicles.
- In-vehicle sound from the front of the cabin (cars and boats, all vehicles, or stereo).
- Master volume, volume boost up to 4x with a soft limiter, mute per radio or all radios, mute in
  background.

**Multiplayer**
- Server-side state with join-in-progress support and permission checks.

**Radio window**
- Station list with search, sorting by name or genre, copyright-free filter and favourites.
- Station logos, album covers (MusicBrainz / Cover Art Archive), track title with copy on click,
  connection status, last ten tracks.
- On/off, random station, volume, personal mute, custom URLs, Streamer Mode button.
- Movable and resizable window, size setting for text and controls.
- Station manager for personal and server station lists.

**Stations**
- 25 default stations, among them four copyright-free ones.
- Stations from mod config, CBA settings (server-wide and personal) and scripts, with conditions.

**Server options**
- Custom stream URLs, pictures for custom streams, copyright-free only, radio only with the engine
  running, operation from outside, driver/commander only, audible range.

**Zeus, Eden, ACE, keys**
- Placeable radio; Eden attributes for the starting station (list) and volume.
- Zeus modules: open radio, turn object into radio, remove radio, Zeus control only.
- ACE interaction menu entries.
- Keys for opening the radio, volume, next/previous station, Streamer Mode and mute all.
- English and German.
