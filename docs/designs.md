# Window designs

Each player picks the look of the radio window, the iWave window and the station manager in
*Options → Addon Options → SkyWave → Window design*. SkyWave comes with:

| Design | Look |
|---|---|
| Default | Title bar from sun yellow over pink to violet, orange accents, control bar with icons. |
| Legacy | The radio window as up to version 1.1: orange title bar, text buttons, no previous/next buttons. |
| Christmas | Red to pine green title bar with blinking fairy lights below it, red accents, a Santa hat on the window corner and light snowfall. |

## Your own design

A design is a class in `CfgSkywaveDesigns`. A small mod with only a `config.cpp` (and its
pictures) adds one; it shows up in the setting by itself. It only changes the look for the
players who load it, so it works as a client-side mod. (Servers that check signatures only let
players in with mods signed with a key the server accepts.)

```cpp
class CfgPatches {
    class my_skywave_ocean {
        name = "SkyWave design: Ocean";
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.20;
        requiredAddons[] = {"skw_ui"};
    };
};

class CfgSkywaveDesigns {
    class skw_default;
    // Inherit from a SkyWave design and change what differs.
    class my_ocean: skw_default {
        displayName = "Ocean";
        // Position in the list (SkyWave's own: 0 to 2).
        order = 10;
        header = "\my\skywave_ocean\data\header_ca.paa";
        accentLine = "\my\skywave_ocean\data\accent_ca.paa";
        colorAccent[] = {0.2, 0.65, 0.95, 1};
    };
};
```

| Entry | Meaning |
|---|---|
| `displayName` | Name in the setting (text or `$STR_` key). |
| `order` | Position in the list, lower first. |
| `layout` | `"default"` (control bar with icons) or `"legacy"` (the radio window up to 1.1). |
| `header` | Picture of the title bar, stretched over it (SkyWave's: 512 x 32 pixels). |
| `accentLine` | Picture of the thin line below the title bar (512 x 4). |
| `logo` | Picture at the left of the title bar (64 x 64, white works best). |
| `colorPanel[]`, `colorCard[]`, `colorField[]` | Window background, the "now playing" card, the frame of the station picture. RGBA, 0 to 1. |
| `colorButton[]` | Buttons; under the mouse they take `colorAccent[]`. |
| `colorAccent[]` | Accent: buttons under the mouse, active switches, favourites, sort headers. |
| `colorMuted[]` | Muted texts. |
| `effect` | `""` or `"snow"`. |
| `decoration` | Picture over the top left corner of the window, `""` for none (SkyWave's hat: 128 x 128). |
| `titleOffset` | Grid cells the logo and title move right, to make room for the decoration (Christmas: 0.25). |
| `lights` | `1`: blinking fairy lights along the title bar. |

Entries left out come from the design you inherit from. The highlight of the selected row in
lists (a neutral light band) and the slider are the same in every design: the game only takes
those from the dialog itself.
