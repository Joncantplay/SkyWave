/*
 * Station list selection: tunes the radio to the chosen station.
 *
 * Arguments:
 * 0: List control <CONTROL>
 * 1: Selected row <NUMBER>
 */
params ["_list", "_row"];

_list call skw_ui_fnc_markSelected;
if (skw_ui_updating || {_row < 0}) exitWith {};

// The focus goes back off the list, so the chosen row shows in the accent colour.
[{
    if (!isNull _this) then {
        ctrlSetFocus ((ctrlParent _this) displayCtrl 1018);
    };
}, _list] call CBA_fnc_execNextFrame;

private _object = uiNamespace getVariable ["skw_ui_target", objNull];
[_object, (_list lnbData [_row, 0]) call skw_core_fnc_getStation] call skw_ui_fnc_playRecord;
