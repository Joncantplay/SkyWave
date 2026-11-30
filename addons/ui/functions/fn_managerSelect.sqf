/*
 * A row of the station manager's list was clicked. One station: its fields are shown for
 * editing. Several (Ctrl or Shift + click): the fields are cleared, Delete and Switch on/off
 * act on all of them.
 */
params ["_list"];

if (skw_ui_managerUpdating) exitWith {};
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
private _rows = lbSelection _list;
if (_rows isEqualTo []) exitWith {};

private _builtin = skw_ui_managerList == "builtin";
private _disabled = skw_core_disabledStations call skw_core_fnc_disabledStationList;

if (count _rows > 1) exitWith {
    skw_ui_managerIndex = -1;
    skw_ui_managerClass = "";
    {
        (_display displayCtrl _x) ctrlSetText "";
    } forEach [2201, 2202, 2203, 2204];
    (_display displayCtrl 2205) cbSetChecked false;
    if (_builtin) then {
        // All of them off: switch them on, else switch them all off.
        private _allOff = _rows findIf {!((_list lbData _x) in _disabled)} < 0;
        [_display, 2306, "", localize (["STR_skw_ui_disable", "STR_skw_ui_enable"] select _allOff)] call skw_ui_fnc_setButton;
    };
    (_display displayCtrl 2304) ctrlSetText format [localize "STR_skw_ui_selectedCount", count _rows];
};

private _row = _rows select 0;
private _fields = if (_builtin) then {
    skw_ui_managerClass = _list lbData _row;
    private _record = skw_core_configStations getOrDefault [skw_ui_managerClass, createHashMap];
    private _off = skw_ui_managerClass in _disabled;
    [_display, 2306, "", localize (["STR_skw_ui_disable", "STR_skw_ui_enable"] select _off)] call skw_ui_fnc_setButton;
    [
        _record getOrDefault ["name", ""],
        ([_record getOrDefault ["url", ""]] + (_record getOrDefault ["fallbacks", []])) joinString ", ",
        _record getOrDefault ["genre", ""],
        _record getOrDefault ["logo", ""],
        _record getOrDefault ["copyrightFree", false]
    ]
} else {
    skw_ui_managerIndex = parseNumber (_list lbData _row);
    skw_ui_managerEntries select skw_ui_managerIndex
};
_fields params ["_name", "_url", "_genre", "_logo", "_free"];
(_display displayCtrl 2201) ctrlSetText _name;
(_display displayCtrl 2202) ctrlSetText _url;
(_display displayCtrl 2203) ctrlSetText _genre;
(_display displayCtrl 2204) ctrlSetText _logo;
(_display displayCtrl 2205) cbSetChecked _free;
(_display displayCtrl 2304) ctrlSetText "";
{
    (_display displayCtrl _x) call skw_ui_fnc_fieldTooltip;
} forEach [2201, 2202, 2203, 2204];
