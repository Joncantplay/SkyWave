/*
 * Opens the radio dialog for an object, where the player last left it. The iWave
 * window is the same dialog in a smaller layout, for the iWave the player carries (their own
 * unit) or one lying on the ground.
 *
 * Arguments:
 * 0: Radio object <OBJECT>
 * 1: Window: "radio" or "pocket" <STRING> (default: "radio")
 */
params [["_object", objNull, [objNull]], ["_kind", "radio", [""]]];

if (isNull _object) exitWith {};
if (!isNull (uiNamespace getVariable ["skw_ui_display", displayNull])) exitWith {};
// An iWave on the ground gets the iWave window, wherever it is opened from.
if (_object isKindOf "skw_portable_placed") then {
    _kind = "pocket";
};

private _pocket = _kind == "pocket";
skw_ui_kind = _kind;
uiNamespace setVariable ["skw_ui_target", _object];
if !(createDialog (["skw_ui_radio", "skw_ui_pocket"] select _pocket)) exitWith {
    skw_ui_kind = "radio";
};

private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (!_pocket) then {
    // The vehicle's or object's name; the logo beside it already says SkyWave.
    (_display displayCtrl 1000) ctrlSetText getText (configOf _object >> "displayName");
};
(_display displayCtrl 1017) ctrlSetTooltip format ["SkyWave %1", skw_core_version];

// Icon buttons whose look does not change (on/off, mute and the Pocket's mode are set by
// skw_ui_fnc_refresh).
private _classic = !_pocket && {skw_ui_designLayout == "legacy"};
private _staticButtons = [
    [1601, "", "X"],
    [1401, "", localize "STR_skw_ui_retry"],
    [1404, "prev"],
    [1405, "next"],
    [1403, "shuffle", ["", localize "STR_skw_ui_random"] select _classic]
];
// The classic design has no previous/next buttons and no volume icon.
{
    [_display, _x, !_classic] call skw_ui_fnc_showButton;
} forEach [1404, 1405];
(_display displayCtrl 1306) ctrlShow !_classic;
if (_pocket) then {
    // Carried: put it down. On the ground: pick it up.
    _staticButtons pushBack ([
        [1462, "pickup", localize "STR_skw_ui_pickUp"],
        [1462, "place", localize "STR_skw_ui_place"]
    ] select (_object isKindOf "CAManBase"));
} else {
    _staticButtons append [
        [1501, "play", localize "STR_skw_ui_playUrl"],
        [1507, "list", localize "STR_skw_ui_manage"]
    ];
};
{
    ([_display] + _x) call skw_ui_fnc_setButton;
} forEach _staticButtons;

// Position and size from last time, else centred at normal size.
skw_ui_window = profileNamespace getVariable [["skw_ui_window", "skw_ui_pocketWindow"] select _pocket, []];
if !(skw_ui_window isEqualTypeArray [0, 0, 0, 0]) then {
    skw_ui_window = ([[], [skw_ui_pocketSize, [0, 0]]] select _pocket) call skw_ui_fnc_defaultWindow;
};
call skw_ui_fnc_layout;
_display call skw_ui_fnc_designApply;
[_display, true] call skw_ui_fnc_snow;

[_display, [[1017, "move"], [1622, "width"], [1623, "height"], [1620, "corner"]], "radio"] call skw_ui_fnc_addDragHandles;

private _slider = _display displayCtrl 1300;
_slider sliderSetRange [0, 100];
_slider sliderSetSpeed [5, 10];
_slider sliderSetPosition (((_object call skw_core_fnc_getState) select 1) * 100);

// Custom URLs only when the server allows them (Zeus always may). The Pocket has no URL field
// (its idcs 1500-1502 belong to other controls there).
if (!_pocket) then {
    private _urlAllowed = skw_core_allowCustomUrls || {!isNull getAssignedCuratorLogic player};
    {
        (_display displayCtrl _x) ctrlShow _urlAllowed;
    } forEach [1500, 1502];
    [_display, 1501, _urlAllowed] call skw_ui_fnc_showButton;
};

skw_ui_pendingVolume = -1;
skw_ui_logoShown = "";
skw_ui_volumeTouched = -10;
skw_ui_stations = [_object, player] call skw_core_fnc_getStations;
// "Copyright-free only" is a box only in the legacy design; otherwise the genre filter has an
// entry "Copyright-free" instead.
if (!_classic) then {
    skw_ui_freeOnly = false;
};
{
    (_display displayCtrl _x) ctrlShow _classic;
} forEach [1702, 1703];
(_display displayCtrl 1702) cbSetChecked skw_ui_freeOnly;
call skw_ui_fnc_fillGenres;
call skw_ui_fnc_fillStations;
skw_ui_historyShown = "";
call skw_ui_fnc_showListMode;
call skw_ui_fnc_refresh;
skw_ui_pfh = [{call skw_ui_fnc_refresh}, 0.2] call CBA_fnc_addPerFrameHandler;
// Away from the station list, so its selected row shows in the accent colour.
[{
    private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
    if (!isNull _display) then {
        ctrlSetFocus (_display displayCtrl 1018);
    };
}] call CBA_fnc_execNextFrame;
