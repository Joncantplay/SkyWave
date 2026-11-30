/*
 * Station manager "Save": stores the form as a new station or over the selected one.
 * A new station with the name of an existing one replaces it.
 */
private _display = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (isNull _display || {!skw_ui_managerEditable} || {skw_ui_managerList == "builtin"}) exitWith {};

private _message = _display displayCtrl 2304;
private _name = trim ctrlText (_display displayCtrl 2201);
private _url = trim ctrlText (_display displayCtrl 2202);
private _entry = [
    _name,
    _url,
    trim ctrlText (_display displayCtrl 2203),
    trim ctrlText (_display displayCtrl 2204),
    cbChecked (_display displayCtrl 2205)
];

if (_name == "") exitWith {
    _message ctrlSetText localize "STR_skw_ui_needName";
};
// Backup addresses follow the main one, separated by commas.
private _addresses = ((_url splitString ",") apply {trim _x}) select {_x != ""};
private _invalid = _addresses findIf {
    private _lower = toLower _x;
    !((_lower select [0, 7]) == "http://" || {(_lower select [0, 8]) == "https://"})
};
if (_addresses isEqualTo [] || {_invalid >= 0}) exitWith {
    _message ctrlSetText localize "STR_skw_ui_invalidUrl";
};
_entry set [1, _addresses joinString ", "];

private _index = skw_ui_managerIndex;
if (_index < 0) then {
    _index = skw_ui_managerEntries findIf {toLower (_x select 0) == toLower _name};
};
if (_index < 0) then {
    _index = skw_ui_managerEntries pushBack _entry;
} else {
    skw_ui_managerEntries set [_index, _entry];
};

call skw_ui_fnc_managerWrite;
// Only the saved station stays selected.
private _list = _display displayCtrl 2100;
skw_ui_managerUpdating = true;
for "_i" from 0 to (lbSize _list - 1) do {
    _list lbSetSelected [_i, false];
};
skw_ui_managerUpdating = false;
call skw_ui_fnc_managerFill;
skw_ui_managerIndex = _index;
skw_ui_managerUpdating = true;
_list lbSetSelected [_index, true];
skw_ui_managerUpdating = false;
_message ctrlSetText format [localize "STR_skw_ui_saved", _name];
