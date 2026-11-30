/*
 * Draws the selected row of the station list in the design's accent colour (the selected
 * row's grey band would otherwise get black text). Only the row selected before and the one
 * selected now are coloured again.
 *
 * Arguments:
 * 0: Station list <CONTROL>
 */
#define WHITE [1, 1, 1, 1]
#define GREY [0.5, 0.52, 0.56, 1]

params [["_list", controlNull, [controlNull]]];

if (isNull _list) exitWith {};
private _rows = (lnbSize _list) select 0;
private _selected = lnbCurSelRow _list;
private _marked = _list getVariable ["skw_ui_marked", -1];

// The row before: grey in Streamer Mode if it would stay silent (value 1 in the name column),
// else the name white and the genre in the accent for personal stations (value 1 in the genre
// column).
// The selected row is coloured again on every call: right after the window opened Arma does
// not always show the colour set while the row was being selected.
if (_marked != _selected && {_marked >= 0} && {_marked < _rows}) then {
    if ((_list lnbValue [_marked, 0]) == 1) then {
        _list lnbSetColor [[_marked, 0], GREY];
        _list lnbSetColor [[_marked, 1], GREY];
    } else {
        _list lnbSetColor [[_marked, 0], WHITE];
        _list lnbSetColor [[_marked, 1], [WHITE, skw_ui_colorAccent] select ((_list lnbValue [_marked, 1]) == 1)];
    };
};
if (_selected >= 0 && {_selected < _rows}) then {
    _list lnbSetColor [[_selected, 0], skw_ui_colorAccent];
    _list lnbSetColor [[_selected, 1], skw_ui_colorAccent];
};
_list setVariable ["skw_ui_marked", _selected];
