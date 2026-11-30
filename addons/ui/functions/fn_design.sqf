/*
 * Loads the design chosen in the setting "Window design" (CfgSkywaveDesigns) into the
 * skw_ui_design* variables, and gives open windows the new look.
 */
private _config = configFile >> "CfgSkywaveDesigns" >> (missionNamespace getVariable ["skw_ui_design", "skw_default"]);
if (!isClass _config) then {
    _config = configFile >> "CfgSkywaveDesigns" >> "skw_default";
};

private _colour = {
    params ["_name", "_default"];
    private _value = getArray (_config >> _name);
    [_default, _value] select (_value isEqualTypeArray [0, 0, 0, 0])
};

skw_ui_designLayout = ["default", "legacy"] select (getText (_config >> "layout") == "legacy");
skw_ui_designHeader = getText (_config >> "header");
skw_ui_designAccentLine = getText (_config >> "accentLine");
skw_ui_designLogo = getText (_config >> "logo");
skw_ui_designEffect = getText (_config >> "effect");
skw_ui_designDecoration = getText (_config >> "decoration");
skw_ui_designTitleOffset = getNumber (_config >> "titleOffset");
skw_ui_designLights = getNumber (_config >> "lights") == 1;
skw_ui_colorPanel = ["colorPanel", [0.06, 0.065, 0.075, 0.95]] call _colour;
skw_ui_colorCard = ["colorCard", [0.13, 0.135, 0.15, 0.9]] call _colour;
skw_ui_colorField = ["colorField", [0, 0, 0, 0.4]] call _colour;
skw_ui_colorButton = ["colorButton", [0.18, 0.185, 0.2, 1]] call _colour;
skw_ui_colorAccent = ["colorAccent", [0.96, 0.58, 0.16, 1]] call _colour;
skw_ui_colorMuted = ["colorMuted", [0.62, 0.64, 0.68, 1]] call _colour;
// Accent and muted colour as "#rrggbb" for structured text.
private _hex = {
    "#" + ((_this select [0, 3]) apply {
        private _byte = round ((_x max 0 min 1) * 255);
        ("0123456789abcdef" select [floor (_byte / 16), 1]) + ("0123456789abcdef" select [_byte % 16, 1])
    } joinString "")
};
skw_ui_accentHex = skw_ui_colorAccent call _hex;
skw_ui_mutedHex = skw_ui_colorMuted call _hex;

if (!hasInterface) exitWith {};

// Windows open right now: the radio or iWave window is opened again (its layout may change),
// the station manager gets the new colours.
private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (!isNull _display) then {
    private _target = uiNamespace getVariable ["skw_ui_target", objNull];
    private _kind = skw_ui_kind;
    closeDialog 0;
    [{_this call skw_ui_fnc_open}, [_target, _kind]] call CBA_fnc_execNextFrame;
};
private _manager = uiNamespace getVariable ["skw_ui_managerDisplay", displayNull];
if (!isNull _manager) then {
    _manager call skw_ui_fnc_designApply;
};
