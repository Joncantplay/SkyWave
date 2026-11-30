/*
 * Sets icon, text and colour of an icon button (see ICON_BUTTON in radio.hpp). Does nothing
 * when they did not change, so the radio window can call it on every refresh.
 *
 * Arguments:
 * 0: Display <DISPLAY>
 * 1: Button idc <NUMBER>
 * 2: Icon name from addons\ui\data (icon_<name>_ca.paa), "" for none <STRING>
 * 3: Text, "" for icon only <STRING>
 * 4: Colour as "#rrggbb" <STRING> (default: white)
 */
params ["_display", "_idc", ["_icon", "", [""]], ["_text", "", [""]], ["_colour", "#ffffff", [""]]];

private _label = _display displayCtrl (_idc + 50);
if (isNull _label) exitWith {};
private _content = [_icon, _text, _colour];
if (_content isEqualTo (_label getVariable ["skw_ui_label", []])) exitWith {};
_label setVariable ["skw_ui_label", _content];
_label call skw_ui_fnc_renderLabel;
