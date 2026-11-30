/*
 * Places all controls of the station manager for its current position and size
 * (skw_ui_managerWindow = [x, y, extra width, extra height]).
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display) exitWith {};

skw_ui_managerWindow = [_display, skw_ui_managerTable, skw_ui_managerSize, skw_ui_managerWindow] call skw_ui_fnc_layoutWindow;

// Room for a decoration over the corner (e.g. the Christmas hat): logo and title move right.
if (skw_ui_designTitleOffset > 0) then {
    private _shift = skw_ui_designTitleOffset * ((safezoneW / safezoneH) min 1.2) / 40 * skw_ui_layoutScale;
    {
        private _control = _display displayCtrl _x;
        private _position = ctrlPosition _control;
        _position set [0, (_position select 0) + _shift];
        _control ctrlSetPosition _position;
        _control ctrlCommit 0;
    } forEach [2031, 2000];
};
[_display, true, 2030] call skw_ui_fnc_lights;
