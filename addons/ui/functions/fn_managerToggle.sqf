/*
 * Station manager, tab "Built-in": switches the selected built-in stations off for everyone
 * on this server, or on again if all of them are off.
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display || {!skw_ui_managerEditable} || {skw_ui_managerList != "builtin"}) exitWith {};

private _list = _display displayCtrl 2100;
private _classes = (lbSelection _list) apply {_list lbData _x};
if (_classes isEqualTo []) exitWith {
    (_display displayCtrl 2304) ctrlSetText localize "STR_skw_ui_selectFirst";
};

private _disabled = skw_core_disabledStations call skw_core_fnc_disabledStationList;
private _allOff = _classes findIf {!(_x in _disabled)} < 0;
if (_allOff) then {
    _disabled = _disabled - _classes;
} else {
    {
        _disabled pushBackUnique _x;
    } forEach _classes;
};
["skw_core_disabledStations", _disabled joinString ", ", "server"] call skw_core_fnc_storeSetting;

// The list keeps the selection, so they can be switched back right away.
call skw_ui_fnc_managerFill;
[_list] call skw_ui_fnc_managerSelect;
private _name = (skw_core_configStations getOrDefault [_classes select 0, createHashMap]) getOrDefault ["name", _classes select 0];
(_display displayCtrl 2304) ctrlSetText (if (count _classes == 1) then {
    format [localize (["STR_skw_ui_disabled", "STR_skw_ui_enabled"] select _allOff), _name]
} else {
    format [localize (["STR_skw_ui_disabledCount", "STR_skw_ui_enabledCount"] select _allOff), count _classes]
});
