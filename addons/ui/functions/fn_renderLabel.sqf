/*
 * Draws the label of an icon button from what skw_ui_fnc_setButton stored, at the size the
 * window layout chose. Disabled buttons are drawn grey.
 *
 * Arguments:
 * 0: Label control <CONTROL>
 */
#define DISABLED "#6b6e75"

params ["_label"];

(_label getVariable ["skw_ui_label", []]) params [["_icon", ""], ["_text", ""], ["_colour", "#ffffff"]];
if (_icon == "" && {_text == ""}) exitWith {};

private _button = (ctrlParent _label) displayCtrl (ctrlIDC _label - 50);
if (!isNull _button && {!ctrlEnabled _button}) then {
    _colour = DISABLED;
} else {
    if (_label getVariable ["skw_ui_hover", false]) then {
        _colour = "#ffffff";
    };
};

// Legacy design: text only on the radio window and the station manager (not the iWave).
if (_text != "" && {skw_ui_designLayout == "legacy"} && {ctrlIDD (ctrlParent _label) != 72102}) then {
    _icon = "";
};

private _parts = [];
if (_icon != "") then {
    _parts pushBack format ["<img image='\z\skw\addons\ui\data\icon_%1_ca.paa'/>", _icon];
};
if (_text != "") then {
    // Structured text: keep the characters that mean markup as plain text.
    _parts pushBack ((_text regexReplace ["&", "&amp;"]) regexReplace ["<", "&lt;"]);
};
_label ctrlSetStructuredText parseText format [
    "<t size='%1' color='%2'>%3</t>",
    _label getVariable ["skw_ui_size", 0.9],
    _colour,
    _parts joinString " "
];
