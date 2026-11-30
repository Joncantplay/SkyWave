/*
 * Fills the genre box of the radio window with the genres of the stations on offer.
 */
private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (isNull _display) exitWith {};

private _genres = [];
{
    private _genre = _x get "genre";
    if (_genre != "") then {
        _genres pushBackUnique _genre;
    };
} forEach skw_ui_stations;
_genres sort true;
// "Copyright-free" filters for copyright-free stations instead of a genre.
private _anyFree = skw_ui_stations findIf {_x get "copyrightFree"} >= 0;
// A genre no station has any more would leave the list empty.
if !(skw_ui_genreFilter in _genres || {skw_ui_genreFilter == "#free" && {_anyFree}}) then {
    skw_ui_genreFilter = "";
};

private _combo = _display displayCtrl 1704;
skw_ui_updating = true;
lbClear _combo;
_combo lbSetData [_combo lbAdd localize "STR_skw_ui_allGenres", ""];
if (_anyFree) then {
    private _row = _combo lbAdd localize "STR_skw_ui_copyrightFree";
    _combo lbSetData [_row, "#free"];
    if (skw_ui_genreFilter == "#free") then {
        _combo lbSetCurSel _row;
    };
};
{
    private _row = _combo lbAdd _x;
    _combo lbSetData [_row, _x];
    if (_x == skw_ui_genreFilter) then {
        _combo lbSetCurSel _row;
    };
} forEach _genres;
if (skw_ui_genreFilter == "") then {
    _combo lbSetCurSel 0;
};
skw_ui_updating = false;
