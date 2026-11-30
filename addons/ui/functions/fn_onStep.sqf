/*
 * Previous / next button: tunes to the station above or below the current one in the list
 * as shown (search and filters apply), wrapping around at the ends.
 *
 * Arguments:
 * 0: Step, 1 = next, -1 = previous <NUMBER>
 */
params [["_step", 1, [0]]];

private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (isNull _display) exitWith {};

private _list = _display displayCtrl 1100;
private _count = (lnbSize _list) select 0;
if (_count == 0) exitWith {
    (localize "STR_skw_ui_noStations") call skw_audio_fnc_hint;
};
private _current = lnbCurSelRow _list;
private _row = if (_current < 0) then {
    [0, _count - 1] select (_step < 0)
} else {
    (_current + _step + _count) % _count
};
// Selecting the row tunes the radio (skw_ui_fnc_onStationSelected).
_list lnbSetCurSelRow _row;
