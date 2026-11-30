/*
 * Fills the station manager's list with the list shown (personal, server-wide or built-in):
 * name on the left (shortened if needed), genre or state on the right. Keeps the selection.
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display) exitWith {};

private _list = _display displayCtrl 2100;
private _selected = (lbSelection _list) apply {_list lbData _x};
private _fontH = 0.85 * (((safezoneW / safezoneH) min 1.2) / 1.2) / 25 * skw_ui_layoutScale;
private _width = (ctrlPosition _list) select 2;

// [name, data, text on the right, colour of the name, colour of the right text]
private _rows = [];
if (skw_ui_managerList == "builtin") then {
    private _disabled = skw_core_disabledStations call skw_core_fnc_disabledStationList;
    private _sorted = [];
    {
        _sorted pushBack [toLower (_y get "name"), _x, _y];
    } forEach skw_core_configStations;
    _sorted sort true;
    {
        _x params ["", "_class", "_record"];
        private _off = _class in _disabled;
        _rows pushBack [
            _record get "name",
            _class,
            [_record get "genre", localize "STR_skw_ui_disabledMark"] select _off,
            [[1, 1, 1, 1], [0.5, 0.52, 0.56, 1]] select _off,
            [[0.62, 0.64, 0.68, 1], [0.95, 0.35, 0.3, 1]] select _off
        ];
    } forEach _sorted;
} else {
    {
        _x params ["_name", "", "_genre", "", "_free"];
        private _info = _genre;
        if (_free) then {
            _info = trim format ["%1 %2", _genre, localize "STR_skw_ui_freeMark"];
        };
        _rows pushBack [_name, str _forEachIndex, _info, [1, 1, 1, 1], [0.62, 0.64, 0.68, 1]];
    } forEach skw_ui_managerEntries;
};

skw_ui_managerUpdating = true;
lbClear _list;
{
    _x params ["_name", "_data", "_right", "_colour", "_rightColour"];
    // Room for the name: the width minus the right text and a gap.
    private _room = _width - ([_display, _right, _fontH] call skw_ui_fnc_textWidth) - 1.5 * _fontH;
    private _row = _list lbAdd ([_display, _name, _room, _fontH] call skw_ui_fnc_fitText);
    _list lbSetData [_row, _data];
    _list lbSetTextRight [_row, _right];
    _list lbSetTooltip [_row, _name];
    _list lbSetColor [_row, _colour];
    _list lbSetColorRight [_row, _rightColour];
    if (_data in _selected) then {
        _list lbSetSelected [_row, true];
    };
} forEach _rows;
skw_ui_managerUpdating = false;
