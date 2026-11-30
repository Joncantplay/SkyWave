/*
 * Fairy lights in designs with "lights = 1": loops of wire side by side along the line below
 * the title bar, a bulb hanging from each, blinking in changing colours.
 *
 * Arguments:
 * 0: Radio or iWave window <DISPLAY>
 * 1: Place them again for the window's size and position <BOOL> (default: false, only blink)
 * 2: The title bar picture's idc <NUMBER> (default: 1010, radio and iWave window)
 */
#define WIRES 1950
#define BULBS 1974
#define MAX_LIGHTS 24

params ["_display", ["_place", false, [false]], ["_header", 1010, [0]]];

if (isNull _display) exitWith {};

if (!skw_ui_designLights) exitWith {
    if (_place) then {
        for "_i" from 0 to MAX_LIGHTS - 1 do {
            (_display displayCtrl (WIRES + _i)) ctrlShow false;
            (_display displayCtrl (BULBS + _i)) ctrlShow false;
        };
    };
};

private _colours = [[0.95, 0.2, 0.2, 1], [0.3, 0.85, 0.35, 1], [1, 0.8, 0.25, 1], [0.35, 0.6, 1, 1]];

if (_place) then {
    (ctrlPosition (_display displayCtrl _header)) params ["_left", "_top", "_width", "_height"];
    private _cellW = ((safezoneW / safezoneH) min 1.2) / 40 * skw_ui_layoutScale;
    private _cellH = (((safezoneW / safezoneH) min 1.2) / 1.2) / 25 * skw_ui_layoutScale;
    // About one loop every 1.3 grid cells, along the bottom edge of the title bar.
    private _count = (floor (_width / (1.3 * _cellW))) max 1 min MAX_LIGHTS;
    private _loop = _width / _count;
    private _wireTop = _top + _height - 0.15 * _cellH;
    private _wireH = 0.45 * _cellH;
    private _bulbW = 0.34 * _cellW;
    private _bulbH = 0.5 * _cellH;
    for "_i" from 0 to MAX_LIGHTS - 1 do {
        private _wire = _display displayCtrl (WIRES + _i);
        private _bulb = _display displayCtrl (BULBS + _i);
        private _shown = _i < _count;
        _wire ctrlShow _shown;
        _bulb ctrlShow _shown;
        if (_shown) then {
            private _loopLeft = _left + _i * _loop;
            _wire ctrlSetPosition [_loopLeft, _wireTop, _loop, _wireH];
            _wire ctrlCommit 0;
            _bulb ctrlSetPosition [_loopLeft + (_loop - _bulbW) / 2, _wireTop + 0.6 * _wireH, _bulbW, _bulbH];
            _bulb ctrlCommit 0;
            if (isNil {_bulb getVariable "skw_ui_colour"}) then {
                _bulb setVariable ["skw_ui_colour", _i % 4];
                _bulb ctrlSetTextColor (_colours select (_i % 4));
            };
        };
    };
};

// Blink: now and then a bulb dims, lights up again or changes its colour.
for "_i" from 0 to MAX_LIGHTS - 1 do {
    private _bulb = _display displayCtrl (BULBS + _i);
    if (ctrlShown _bulb && {random 1 < 0.25}) then {
        private _colour = _bulb getVariable ["skw_ui_colour", 0];
        if (random 1 < 0.5) then {
            _colour = (_colour + 1) % 4;
            _bulb setVariable ["skw_ui_colour", _colour];
        };
        private _shade = +(_colours select _colour);
        if (random 1 < 0.35) then {
            _shade set [3, 0.35];
        };
        _bulb ctrlSetTextColor _shade;
    };
};
