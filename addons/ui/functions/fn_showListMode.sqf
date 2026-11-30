/*
 * Shows either the station list with its column headers or the track history.
 */
private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (isNull _display) exitWith {};

{
    (_display displayCtrl _x) ctrlShow !skw_ui_historyMode;
} forEach [1100, 1710, 1711, 1712];
(_display displayCtrl 1105) ctrlShow skw_ui_historyMode;
// The switch is a button: clock and "Recently played", or the list and "Back to stations"
// (in the accent colour). The iWave window has no room for the text, only the icon.
private _text = if (skw_ui_kind == "pocket") then {""} else {
    localize (["STR_skw_ui_history", "STR_skw_ui_backToStations"] select skw_ui_historyMode)
};
[_display, 1714, ["history", "list"] select skw_ui_historyMode, _text, ["#ffffff", skw_ui_accentHex] select skw_ui_historyMode] call skw_ui_fnc_setButton;
(_display displayCtrl 1714) ctrlSetTooltip localize (["STR_skw_ui_historyTooltip", "STR_skw_ui_backToStations"] select skw_ui_historyMode);
