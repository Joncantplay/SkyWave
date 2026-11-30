/*
 * Measures how wide a text is drawn in the station lists' font. Uses an invisible text control
 * outside the screen, made once per window.
 *
 * Arguments:
 * 0: The window <DISPLAY>
 * 1: Text <STRING>
 * 2: Font height <NUMBER>
 *
 * Return: Width in screen units <NUMBER>
 */
params [["_display", displayNull, [displayNull]], ["_text", "", [""]], ["_size", 0.03, [0]]];

if (isNull _display) exitWith {0};

private _measure = _display getVariable ["skw_ui_measure", controlNull];
if (isNull _measure) then {
    _measure = _display ctrlCreate ["RscText", -1];
    _measure ctrlSetPosition [-10, -10, 1, 0.05];
    _measure ctrlSetFont "RobotoCondensed";
    _measure ctrlSetTextColor [0, 0, 0, 0];
    _measure ctrlSetBackgroundColor [0, 0, 0, 0];
    _measure ctrlCommit 0;
    _display setVariable ["skw_ui_measure", _measure];
};
_measure ctrlSetFontHeight _size;
_measure ctrlSetText _text;
ctrlTextWidth _measure
