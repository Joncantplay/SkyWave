/*
 * Places all controls of the radio window (or the Pocket window) for its current position
 * and size (skw_ui_window = [x, y, extra width, extra height]).
 */
private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (isNull _display) exitWith {};

private _pocket = skw_ui_kind == "pocket";
skw_ui_window = [
    _display,
    switch (true) do {
        case (_pocket): {skw_ui_pocketTable};
        case (skw_ui_designLayout == "legacy"): {skw_ui_layoutTableClassic};
        default {skw_ui_layoutTable};
    },
    [skw_ui_windowSize, skw_ui_pocketSize] select _pocket,
    skw_ui_window
] call skw_ui_fnc_layoutWindow;
call skw_ui_fnc_placeSortArrow;
// Room for a decoration over the corner (e.g. the Christmas hat): logo and title move right.
if (skw_ui_designTitleOffset > 0) then {
    private _shift = skw_ui_designTitleOffset * ((safezoneW / safezoneH) min 1.2) / 40 * skw_ui_layoutScale;
    {
        private _control = _display displayCtrl _x;
        private _position = ctrlPosition _control;
        _position set [0, (_position select 0) + _shift];
        if (_x == 1000) then {
            _position set [2, (_position select 2) - _shift];
        };
        _control ctrlSetPosition _position;
        _control ctrlCommit 0;
    } forEach [1011, 1000];
};
[_display, true] call skw_ui_fnc_lights;

// While the window is dragged the snow is hidden; it starts over once it was let go
// (skw_ui_fnc_stopDrag), so it does not restart with every frame of the drag.
if (skw_ui_drag isEqualTo []) then {
    [_display, true] call skw_ui_fnc_snow;
} else {
    for "_idc" from 1900 to 1917 do {
        (_display displayCtrl _idc) ctrlShow false;
    };
};
