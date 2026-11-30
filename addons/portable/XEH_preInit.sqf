// When the player last asked the server to switch their iWave off (see skw_portable_fnc_watch).
skw_portable_offSent = -10;
skw_portable_actionUnit = objNull;
skw_portable_actionId = -1;

// Settings in their own tab "SkyWave iWave", in groups like other large mods do.
#define TAB "SkyWave iWave"

[
    "skw_portable_enabled", "CHECKBOX",
    [localize "STR_skw_portable_enabled", localize "STR_skw_portable_enabled_tooltip"],
    [TAB, localize "STR_skw_portable_groupServer"],
    true,
    1
] call CBA_fnc_addSetting;

[
    "skw_portable_range", "SLIDER",
    [localize "STR_skw_portable_range", localize "STR_skw_portable_range_tooltip"],
    [TAB, localize "STR_skw_portable_groupServer"],
    [5, 60, 25, 0],
    1
] call CBA_fnc_addSetting;

[
    "skw_portable_ear", "LIST",
    [localize "STR_skw_portable_ear", localize "STR_skw_portable_ear_tooltip"],
    [TAB, localize "STR_skw_portable_groupHeadphones"],
    [[0, 1, 2], [localize "STR_skw_portable_earBoth", localize "STR_skw_portable_earLeft", localize "STR_skw_portable_earRight"], 0],
    0
] call CBA_fnc_addSetting;

[
    "skw_portable_duck", "CHECKBOX",
    [localize "STR_skw_portable_duck", localize "STR_skw_portable_duck_tooltip"],
    [TAB, localize "STR_skw_portable_groupTraffic"],
    true,
    0
] call CBA_fnc_addSetting;

[
    "skw_portable_duckWhich", "LIST",
    [localize "STR_skw_portable_duckWhich", localize "STR_skw_portable_duckWhich_tooltip"],
    [TAB, localize "STR_skw_portable_groupTraffic"],
    [[0, 1], [localize "STR_skw_portable_duckOwn", localize "STR_skw_portable_duckAll"], 0],
    0
] call CBA_fnc_addSetting;

// How much quieter: 0.5 = half as loud, 1 = silent.
[
    "skw_portable_duckAmount", "SLIDER",
    [localize "STR_skw_portable_duckAmount", localize "STR_skw_portable_duckAmount_tooltip"],
    [TAB, localize "STR_skw_portable_groupTraffic"],
    [0, 1, 0.7, 0, true],
    0
] call CBA_fnc_addSetting;

[
    "skw_portable_muteOthers", "CHECKBOX",
    [localize "STR_skw_portable_muteOthers", localize "STR_skw_portable_muteOthers_tooltip"],
    [TAB, localize "STR_skw_portable_groupOthers"],
    false,
    0
] call CBA_fnc_addSetting;

if (!hasInterface) exitWith {};

// No key by default; "Open radio" (Ctrl + Shift + R) opens the iWave too when no radio is in reach.
[
    TAB, "skw_portable_open",
    [localize "STR_skw_portable_keyOpen", localize "STR_skw_portable_keyOpen_tooltip"],
    {call skw_ui_fnc_openPocket},
    {}
] call CBA_fnc_addKeybind;
