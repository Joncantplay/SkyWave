/*
 * Snow in designs with the effect "snow": a few faint flakes drifting down the window,
 * behind the controls. The game moves them (ctrlCommit with a duration); this only sends a
 * flake back to the top when it arrived, so it costs next to nothing. Called with every
 * window refresh (five times a second).
 *
 * Arguments:
 * 0: Radio or iWave window <DISPLAY>
 * 1: Start again: all flakes spread over the window anew, e.g. after moving it <BOOL> (default: false)
 */
#define FIRST 1900
#define LAST 1917

params ["_display", ["_restart", false, [false]]];

if (isNull _display || {skw_ui_designEffect != "snow"} || {skw_ui_drag isNotEqualTo []}) exitWith {};

// The window's panel, below the title bar.
(ctrlPosition (_display displayCtrl 1001)) params ["_left", "_top", "_width", "_height"];
private _cellW = ((safezoneW / safezoneH) min 1.2) / 40 * skw_ui_layoutScale;
private _cellH = (((safezoneW / safezoneH) min 1.2) / 1.2) / 25 * skw_ui_layoutScale;
_top = _top + 1.4 * _cellH;
_height = _height - 1.4 * _cellH;
if (_width <= 0 || {_height <= 0}) exitWith {};

for "_idc" from FIRST to LAST do {
    private _flake = _display displayCtrl _idc;
    if (_restart || {ctrlCommitted _flake}) then {
        // A new flake: at the top, or anywhere when the snow starts.
        private _size = 0.3 + random 0.35;
        private _w = _size * _cellW;
        private _h = _size * _cellH;
        private _first = _restart || {!(_flake getVariable ["skw_ui_falling", false])};
        private _posX = _left + random (_width - _w);
        private _posY = if (_first) then {_top + random (_height - _h)} else {_top};
        _flake ctrlSetPosition [_posX, _posY, _w, _h];
        _flake ctrlSetTextColor [1, 1, 1, 0.2 + random 0.3];
        _flake ctrlCommit 0;
        // Then slowly down to the bottom, drifting a little sideways.
        private _bottom = _top + _height - _h;
        private _drift = (random 2 - 1) * _cellW;
        _flake ctrlSetPosition [((_posX + _drift) max _left) min (_left + _width - _w), _bottom, _w, _h];
        _flake ctrlCommit ((_bottom - _posY) / _height * (9 + random 6));
        _flake setVariable ["skw_ui_falling", true];
    };
};
