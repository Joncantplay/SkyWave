# Settings

All settings are in *Options → Addon Options*, in five tabs: *SkyWave* (sound, Streamer Mode, status messages), *SkyWave Window*, *SkyWave Server*, *SkyWave Stations* and *SkyWave iWave*. "Server" settings are decided by
the server (or the mission) and apply to everyone; the others are each player's own.

| Tab · group | Setting | Scope | Default | Meaning |
|---|---|---|---|---|
| SkyWave · Audio | Master volume | player | 80 % | Volume of all radios for this player. |
| SkyWave · Audio | Volume boost | player | 1x | Multiplies the volume (up to 4x) for quiet streams; loud peaks are rounded off instead of distorting. |
| SkyWave · Audio | 3D sound inside vehicles | player | Cars and boats only | The radio of your own vehicle sounds as if it came from the front centre of the cabin (also in third person). Off: plain stereo. Also: all vehicles (including helicopters and planes). |
| SkyWave · Audio | Mute in background | player | off | Silence radios while Arma is not the active window. |
| SkyWave · Audio | Mute all radios | player | off | Silence every radio for this player only. |
| SkyWave · Streamer Mode | Streamer Mode | player | off | Silence stations not marked copyright-free, for this player only. |
| SkyWave · Status | Status messages | player | Off | Show connection status and track changes as hint or in the chat. |
| SkyWave · Status | Messages from Zeus radios | player | on | Status messages also for radios a Zeus created; off: only for normal radios. |
| SkyWave · Status | Show album covers | player | on | Look up the cover of the current track (track titles go to musicbrainz.org, images come from coverartarchive.org). |
| SkyWave Window · Controls | Scroll wheel entry | player | on | Show "SkyWave radio" in the action menu. With ACE the radio is also in the interaction menu. |
| SkyWave Window · Look | Window design | player | Default | Look of the radio window, the iWave and the station manager: *Default*, *Legacy* (the radio window up to 1.1, orange title bar, text buttons), *Christmas*, or designs from other mods, see [designs.md](designs.md). |
| SkyWave Window · Look | Radio window size | player | 100 % | Size of text, buttons and title bar in the radio window (80–140 %). The window itself is resized by dragging its right or bottom edge or its corner. |
| SkyWave Window · Look | Reset radio window | player | — | Tick and press OK: the radio window and the station manager go back to the middle of the screen at normal size (if one got lost while dragging). Unticks itself. |
| SkyWave Server · Streams and sound | Audible range | server | 120 m | Distance up to which radios can be heard. |
| SkyWave Server · Streams and sound | Allow custom stream URLs | server | on | Players may play any stream address (Zeus always may). |
| SkyWave Server · Streams and sound | Allow images for custom streams | server | on | Logos and album covers for streams played by URL (custom URLs, players' own stations). Off: those show the default radio icon. |
| SkyWave Server · Operation | Radio only with engine running | server | off | Vehicle radios fall silent while the engine is off (the stream keeps running, so it plays on at once). Placed radios are not affected. |
| SkyWave Server · Empty server | Switch radios off when the server is empty | server | on | When the last player leaves a multiplayer server, every radio is switched off. |
| SkyWave Server · Streams and sound | Copyright-free stations only | server | off | Only stations marked copyright-free can be played. |
| SkyWave Server · Operation | Operate from outside | server | off | Players standing next to a vehicle (about 4 m from it) can operate its radio. |
| SkyWave Server · Operation | Driver and commander only | server | off | Inside a vehicle only driver (pilot) and commander can operate the radio. |
| SkyWave Stations · Built-in stations | Built-in stations | server | on | Offer the stations that come with SkyWave. |
| SkyWave Stations · Built-in stations | Switched-off built-in stations | server | empty | Built-in stations nobody can choose on this server (class names, separated by commas). Easier: station manager, tab *Built-in*. |
| SkyWave Stations · Station lists | Server stations | server | empty | Station list for everyone, see [stations.md](stations.md). |
| SkyWave Stations · Station lists | My stations | player | empty | Personal station list, see [stations.md](stations.md). |
| SkyWave iWave · Server | Allow iWave | server | on | Players can play music on an iWave they carry. |
| SkyWave iWave · Server | iWave speaker range | server | 25 m | Distance up to which others hear an iWave played through its speaker. |
| SkyWave iWave · Headphones | iWave headphones | player | Both ears | Headphones on both ears, only the left or only the right one; also with *L* and *R* in the iWave window. |
| SkyWave iWave · Radio traffic | Lower iWave during radio traffic | player | on | With TFAR or ACRE: while you transmit or hear someone on the radio, your carried iWave plays quieter for you. iWaves on the ground and vehicle radios are not affected. |
| SkyWave iWave · Radio traffic | Which iWaves get quieter | player | Only my own | Only your own carried iWave, or also those other players carry. |
| SkyWave iWave · Radio traffic | Reduce iWave during radio traffic by | player | 70 % | How much quieter: 50 % is half as loud, 100 % silent. |
| SkyWave iWave · Other players | Mute other players' iWaves | player | off | You no longer hear iWaves other players carry. Placed iWaves still play. |

## Keys

*Options → Controls → Configure Addons → SkyWave*:

| Action | Default |
|---|---|
| Open radio | Ctrl + Shift + R |
| Open iWave (group *SkyWave iWave*) | not set |
| Toggle Streamer Mode | not set |
| Mute / unmute all radios | not set |
| Radio louder / quieter (10 % steps) | not set |
| Next / previous station | not set |

The last four work on the vehicle you sit in or the radio you look at, without opening the
window; with no radio in reach they work on the SkyWave iWave you carry. *Open radio* also
opens the iWave then. Next/previous follow the order of the radio window: favourites first.

## Streamer Mode

Streamer Mode only changes what the player hears: stations without the copyright-free mark
are not downloaded or played for them, while other players keep listening. A stream played
by URL counts as copyright-free when a known station with the same URL is marked so.
Players toggle it in the settings, with the button in the radio window's title bar, or with
a key.

## Who can operate a radio

- **Zeus:** every radio, also through the Zeus module *SkyWave radio* (place it on a vehicle or radio).
- **Vehicles:** everyone inside; with *Driver and commander only* just those two seats; with
  *Operate from outside* also players standing next to it (about 4 m from the vehicle).
- **Placed radios** (*SkyWave radio* object in the editor and for Zeus): everyone within about 3 m.
- **Any object Zeus turned into a radio** (module *Turn object into radio*): from close by,
  and from inside if it is a vehicle.

Zeus removes the radio of any vehicle or object with the module *Remove radio*; *Turn object
into radio* gives it back.

With the module *Zeus control only* Zeus locks a radio so players can no longer operate it,
from inside or outside; placing it again unlocks it.

Distances count from the object's edge, so large objects like buildings work as well.

The radio opens from the action menu (scroll wheel) when sitting in a vehicle or looking at
one or at a placed radio, or with the key *Open radio*.

With ACE, the radio is also in the ACE interaction menu (interaction key) of vehicles, placed
radios and objects Zeus turned into a radio. Sitting in a vehicle, the interaction key shows
it among the vehicle's own actions, next to "Change seat".

## Eden editor

Vehicles and SkyWave radios have the attributes *SkyWave → Station at mission start* (a list of
the built-in stations, or *(off)*) and *Radio volume*. For a stream URL or a station from a
server list, put `if (isServer) then {[this, "URL or station"] call skw_core_fnc_setStation}`
in the object's init field.

## Radio window

- **Title bar:** drag it to move the window; the button switches Streamer Mode. Drag the right
  edge, the bottom edge or the bottom right corner to resize; the station list grows with the
  window. Position and size are kept per player.
- **Now playing:** station logo or album cover, station name, current track (click to copy it)
  and connection status. *Retry* appears next to the status when the connection was lost.
- **Star** next to the station name: adds the station to your favourites; they stand at the
  top of the list (kept in your profile).
- **Volume:** the slider changes the volume for everyone. Untick *For everyone* next to it to
  keep an own volume for this radio that only you hear; tick it again to follow the shared one.
- **Control bar:** previous and next station, on/off (resumes the last station), random station
  (from the list as shown, search and filter apply), mute for me (only you). Hover over a
  button to see what it does.
- **Station list:** search, genre filter (its entry *Copyright-free* shows only copyright-free stations; the Legacy design has a *Copyright-free only* box instead), *Recently played* beside it, click a column header to sort by name or
  genre (click again to reverse). Copyright-free stations are marked, personal ones are orange.
- **Recently played** above the list: the last ten tracks of this radio; click one to copy it.
- **Custom stream URL** (if the server allows it) and *Manage stations* for the station lists.
  The station manager can be moved and resized like the radio window. Hover over an input
  field to see its whole text. Ctrl + click selects several stations, Shift + click a range;
  *Delete* and *Switch off/on* then act on all of them.
- Status messages (setting *Status messages*) only come from the radio you sit in, stand
  next to or have open.

## SkyWave iWave

A portable music player, found in the Arsenal and in inventories as *iWave* (a normal
item for uniform, vest or backpack, not the radio slot, so TFAR and ACRE are not affected).

- **Open it** with the action menu entry *iWave*, the key *Open iWave*, *Open
  radio* when no radio is in reach, or the ACE self-interaction.
- **Headphones or speaker:** with headphones (the default) only you hear it, on both ears or,
  with the *L* or *R* button beside *Headphones*, on one ear only (click it again for both); with the speaker
  everyone close by hears it in 3D, up to the *iWave speaker range*, and so do you: from behind
  your back if it is in the backpack (a little muffled), from the left of your chest in the vest,
  from your right hip in the uniform.
- **Window:** like the radio window, smaller: now playing, the control bar, volume, search,
  genre filter (with *Copyright-free*), the station list sortable by name or genre, and the last
  tracks (clock button). Custom URLs and the
  station manager stay in the radio window.
- **Place on ground:** the iWave lies in front of you and keeps playing through its speaker,
  like a placed radio, up to the *iWave speaker range*: anyone close by can operate it, and
  anyone without an iWave can pick it up (action menu, ACE or *Pick up* in its window) and takes
  the station with them. Opened on the ground, it shows the iWave window (speaker only).
  Whoever already heard it keeps hearing it without reconnecting.
- It falls silent when you die, when you no longer carry it, or when the server switches
  iWaves off. Each player carries one iWave.

