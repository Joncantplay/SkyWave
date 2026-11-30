/*
 * Shortens a text with "…" so it fits a width, e.g. a long station name in front of the genre
 * column. Counts whole characters, so names in other alphabets are cut cleanly.
 *
 * Arguments:
 * 0: The window the text is shown in <DISPLAY>
 * 1: Text <STRING>
 * 2: Width in screen units <NUMBER>
 * 3: Font height <NUMBER>
 *
 * Return: The text, shortened if needed <STRING>
 */
params [["_display", displayNull, [displayNull]], ["_text", "", [""]], ["_width", 1, [0]], ["_size", 0.03, [0]]];

if ([_display, _text, _size] call skw_ui_fnc_textWidth <= _width) exitWith {_text};

private _chars = toArray _text;
private _count = count _chars;
while {_count > 1 && {([_display, toString (_chars select [0, _count]) + "…", _size] call skw_ui_fnc_textWidth) > _width}} do {
    _count = _count - 1;
};
(trim toString (_chars select [0, _count])) + "…"
