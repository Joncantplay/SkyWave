/*
 * Station manager "New": clears the form for a new station.
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display) exitWith {};

skw_ui_managerIndex = -1;
skw_ui_managerClass = "";
{
    (_display displayCtrl _x) ctrlSetText "";
} forEach [2201, 2202, 2203, 2204, 2304];
(_display displayCtrl 2205) cbSetChecked false;
{
    (_display displayCtrl _x) call skw_ui_fnc_fieldTooltip;
} forEach [2201, 2202, 2203, 2204];

private _list = _display displayCtrl 2100;
skw_ui_managerUpdating = true;
for "_i" from 0 to (lbSize _list - 1) do {
    _list lbSetSelected [_i, false];
};
skw_ui_managerUpdating = false;
