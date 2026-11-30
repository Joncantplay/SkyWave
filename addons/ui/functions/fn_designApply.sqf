/*
 * Gives a window the colours and pictures of the current design (skw_ui_fnc_design).
 *
 * Arguments:
 * 0: Radio window, iWave window or station manager <DISPLAY>
 */
params ["_display"];

if (isNull _display) exitWith {};

// Station manager: panel, accent line and buttons.
if (ctrlIDD _display == 72101) exitWith {
    (_display displayCtrl 2010) ctrlSetBackgroundColor skw_ui_colorPanel;
    {
        _x params ["_idc", "_picture"];
        if (_picture != "") then {
            (_display displayCtrl _idc) ctrlSetText _picture;
        };
    } forEach [[2030, skw_ui_designHeader], [2011, skw_ui_designAccentLine], [2031, skw_ui_designLogo]];
    private _decoration = _display displayCtrl 2039;
    _decoration ctrlShow (skw_ui_designDecoration != "");
    if (skw_ui_designDecoration != "") then {
        _decoration ctrlSetText skw_ui_designDecoration;
    };
    [_display, true, 2030] call skw_ui_fnc_lights;
    {
        _x params ["_idc", "_colour"];
        private _back = _display displayCtrl _idc;
        _back setVariable ["skw_ui_normal", _colour];
        _back ctrlSetBackgroundColor _colour;
    } forEach ([2341, 2342, 2343, 2041, 2042, 2044, 2345, 2346] apply {[_x, skw_ui_colorButton]})
        + [[2049, [0, 0, 0, 0.25]]];
};

(_display displayCtrl 1001) ctrlSetBackgroundColor skw_ui_colorPanel;
(_display displayCtrl 1013) ctrlSetBackgroundColor skw_ui_colorCard;
(_display displayCtrl 1014) ctrlSetBackgroundColor skw_ui_colorField;
{
    _x params ["_idc", "_picture"];
    if (_picture != "") then {
        (_display displayCtrl _idc) ctrlSetText _picture;
    };
} forEach [[1010, skw_ui_designHeader], [1012, skw_ui_designAccentLine], [1011, skw_ui_designLogo]];

// Accent texts: sort headers and the history switch of the radio window.
{
    (_display displayCtrl _x) ctrlSetTextColor skw_ui_colorAccent;
} forEach [1710, 1711, 1712, 1714];
// Button backgrounds; X and Streamer Mode stay see-through on the title bar. Under the mouse
// they all take the accent (skw_ui_fnc_buttonHover).
{
    _x params ["_idc", "_colour"];
    private _back = _display displayCtrl _idc;
    _back setVariable ["skw_ui_normal", _colour];
    _back ctrlSetBackgroundColor _colour;
} forEach (([
    [1440, 1442, 1443, 1444, 1445, 1541, 1547, 1754, 1441],
    [1440, 1443, 1444, 1445, 1500, 1501, 1502, 1503, 1504, 1754, 1441]
] select (ctrlIDD _display == 72102)) apply {[_x, skw_ui_colorButton]})
    + [[1641, [0, 0, 0, 0.25]], [1642, [0, 0, 0, 0.25]]];

// Decoration over the top left corner (e.g. the Christmas hat).
private _decoration = _display displayCtrl 1009;
_decoration ctrlShow (skw_ui_designDecoration != "");
if (skw_ui_designDecoration != "") then {
    _decoration ctrlSetText skw_ui_designDecoration;
};

[_display, true] call skw_ui_fnc_lights;

// Snow only in designs that have it.
for "_idc" from 1900 to 1917 do {
    (_display displayCtrl _idc) ctrlShow (skw_ui_designEffect == "snow");
};
