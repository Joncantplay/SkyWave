/*
 * Shows or hides an icon button with its background and label, and enables or disables it
 * (a disabled button is drawn grey).
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Button idc <NUMBER>
 * 2: Shown <BOOL>
 * 3: Enabled <BOOL> (default: true)
 */
params ["_display", "_idc", ["_show", true, [true]], ["_enable", true, [true]]];

private _button = _display displayCtrl _idc;
if (isNull _button) exitWith {};
{
    (_display displayCtrl _x) ctrlShow _show;
} forEach [_idc, _idc + 40, _idc + 50];
if (ctrlEnabled _button != _enable) then {
    _button ctrlEnable _enable;
    [_button, false] call skw_ui_fnc_buttonHover;
    (_display displayCtrl (_idc + 50)) call skw_ui_fnc_renderLabel;
};
