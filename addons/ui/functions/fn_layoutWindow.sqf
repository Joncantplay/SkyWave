/*
 * Places the controls of a movable, resizable window from its layout table, at the size
 * chosen in the setting skw_ui_scale, keeping it on screen and no smaller than its minimum.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Layout table: [[idc, x, y, w, h, font height (0 = none), stretch], ...] <ARRAY>
 * 2: Smallest size in grid cells [w, h] <ARRAY>
 * 3: Window: [x, y, extra width, extra height] <ARRAY>
 *
 * Return: The window, moved back on screen if needed <ARRAY>
 */
params ["_display", "_table", "_size", "_window"];

private _cellW = ((safezoneW / safezoneH) min 1.2) / 40;
private _cellH = (((safezoneW / safezoneH) min 1.2) / 1.2) / 25;
_size params ["_cellsW", "_cellsH"];

_window params ["_left", "_top", "_extraW", "_extraH"];
private _scale = skw_ui_scale min ((safezoneW / (_cellsW * _cellW)) min (safezoneH / (_cellsH * _cellH)));
skw_ui_layoutScale = _scale;
_extraW = (_extraW min (safezoneW / (_cellW * _scale) - _cellsW)) max 0;
_extraH = (_extraH min (safezoneH / (_cellH * _scale) - _cellsH)) max 0;
private _width = (_cellsW + _extraW) * _cellW * _scale;
private _height = (_cellsH + _extraH) * _cellH * _scale;
_left = (_left max safezoneX) min (safezoneX + safezoneW - _width);
_top = (_top max safezoneY) min (safezoneY + safezoneH - _height);

{
    _x params ["_idc", "_cx", "_cy", "_cw", "_ch", "_font", "_stretch"];
    _stretch params ["_sx", "_sy", "_sw", "_sh"];
    private _control = _display displayCtrl _idc;
    _control ctrlSetPosition [
        _left + (_cx + _sx * _extraW) * _cellW * _scale,
        _top + (_cy + _sy * _extraH) * _cellH * _scale,
        (_cw + _sw * _extraW) * _cellW * _scale,
        (_ch + _sh * _extraH) * _cellH * _scale
    ];
    if (_font > 0) then {
        // Structured text (icon button labels) is sized by its text, in grid cells.
        if (ctrlType _control == 13) then {
            _control setVariable ["skw_ui_size", _font * _scale];
            _control call skw_ui_fnc_renderLabel;
        } else {
            _control ctrlSetFontHeight (_font * _cellH * _scale);
        };
    };
    _control ctrlCommit 0;
} forEach _table;

[_left, _top, _extraW, _extraH]
