/*
 * Fills the station list of the open dialog (order: skw_ui_fnc_listStations).
 * Favourites get a star.
 */
#define STAR "\z\skw\addons\ui\data\star_ca.paa"
#define NO_PICTURE "#(argb,8,8,3)color(0,0,0,0)"
#define GREY [0.5, 0.52, 0.56, 1]

private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (isNull _display) exitWith {};

private _search = toLower trim ctrlText (_display displayCtrl 1700);
private _list = _display displayCtrl 1100;
// Long names are shortened so they do not run into the genre column (the star in front
// takes about one line height).
private _fontH = 0.85 * (((safezoneW / safezoneH) min 1.2) / 1.2) / 25 * skw_ui_layoutScale;
private _split = [0.6, 0.62] select (skw_ui_kind == "pocket");
private _nameWidth = ((ctrlPosition _list) select 2) * _split - 1.6 * _fontH;
// The genre column ends before the scroll bar.
private _genreWidth = ((ctrlPosition _list) select 2) * (1 - _split) - 1.2 * _fontH;
skw_ui_updating = true;
lnbClear _list;
_list setVariable ["skw_ui_marked", -1];
// Streamer Mode: stations that would stay silent are greyed out (see skw_ui_fnc_refresh).
skw_ui_streamerListed = skw_audio_streamerMode;
{
    private _personal = (_x get "source") == "personal";
    private _label = _x get "genre";
    if (_personal && {_label == ""}) then {
        _label = localize "STR_skw_ui_myStation";
    };
    if (_x get "copyrightFree") then {
        _label = trim format ["%1 %2", _label, localize "STR_skw_ui_freeMark"];
    };
    private _row = _list lnbAddRow [
        [_display, _x get "name", _nameWidth, _fontH] call skw_ui_fnc_fitText,
        [_display, _label, _genreWidth, _fontH] call skw_ui_fnc_fitText
    ];
    _list lnbSetData [[_row, 0], _x get "class"];
    // Personal stations get the genre in the accent colour (value 1 in the genre column). In
    // Streamer Mode the stations that are not copyright-free are grey (value 1 in the name
    // column). See skw_ui_fnc_markSelected.
    if (_personal) then {
        _list lnbSetColor [[_row, 1], skw_ui_colorAccent];
        _list lnbSetValue [[_row, 1], 1];
    };
    if (skw_audio_streamerMode && {!(_x get "copyrightFree")}) then {
        _list lnbSetColor [[_row, 0], GREY];
        _list lnbSetColor [[_row, 1], GREY];
        _list lnbSetValue [[_row, 0], 1];
    };
    // Empty picture on the other rows keeps the names aligned.
    _list lnbSetPicture [[_row, 0], [NO_PICTURE, STAR] select ((_x get "class") in skw_ui_favourites)];
    _list lnbSetPictureColor [[_row, 0], skw_ui_colorAccent];
} forEach ([skw_ui_stations, _search] call skw_ui_fnc_listStations);
_list lnbSetCurSelRow -1;
skw_ui_updating = false;
_list call skw_ui_fnc_markSelected;

(_display displayCtrl 1710) ctrlSetText localize "STR_skw_ui_station";
(_display displayCtrl 1711) ctrlSetText localize "STR_skw_ui_genre";
call skw_ui_fnc_placeSortArrow;
