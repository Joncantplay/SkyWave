/*
 * Lights up an icon button while the mouse is over it: accent background, white label.
 *
 * Arguments:
 * 0: The clickable part of the button <CONTROL>
 * 1: Mouse over it <BOOL>
 */
params ["_button", "_over"];

private _back = (ctrlParent _button) displayCtrl (ctrlIDC _button + 40);
private _normal = _back getVariable ["skw_ui_normal", skw_ui_colorButton];
private _lit = _over && {ctrlEnabled _button};
_back ctrlSetBackgroundColor ([_normal, skw_ui_colorAccent] select _lit);

// The label turns white on the accent, so a label in the accent colour stays readable.
private _label = (ctrlParent _button) displayCtrl (ctrlIDC _button + 50);
if (!isNull _label && {(_label getVariable ["skw_ui_hover", false]) isNotEqualTo _lit}) then {
    _label setVariable ["skw_ui_hover", _lit];
    _label call skw_ui_fnc_renderLabel;
};
