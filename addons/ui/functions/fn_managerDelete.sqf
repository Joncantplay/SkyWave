/*
 * Station manager: removes the selected stations from the personal or server-wide list.
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display || {!skw_ui_managerEditable} || {skw_ui_managerList == "builtin"}) exitWith {};

private _list = _display displayCtrl 2100;
private _indexes = (lbSelection _list) apply {parseNumber (_list lbData _x)};
if (_indexes isEqualTo []) exitWith {
    (_display displayCtrl 2304) ctrlSetText localize "STR_skw_ui_selectFirst";
};

private _name = (skw_ui_managerEntries select (_indexes select 0)) select 0;
// From the back, so the other indexes stay valid.
_indexes sort false;
{
    skw_ui_managerEntries deleteAt _x;
} forEach _indexes;

// Nothing selected any more (the list is rebuilt without them).
for "_i" from 0 to (lbSize _list - 1) do {
    _list lbSetSelected [_i, false];
};
call skw_ui_fnc_managerWrite;
call skw_ui_fnc_managerFill;
call skw_ui_fnc_managerNew;
(_display displayCtrl 2304) ctrlSetText (if (count _indexes == 1) then {
    format [localize "STR_skw_ui_removed", _name]
} else {
    format [localize "STR_skw_ui_removedCount", count _indexes]
});
