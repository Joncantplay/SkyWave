/*
 * Pocket window: plays through the speaker (everyone close by hears it) or the headphones
 * (only this player).
 *
 * Arguments:
 * 0: "speaker" or "headphones" <STRING>
 */
params [["_mode", "speaker", [""]]];

if !(_mode in ["speaker", "headphones"]) exitWith {};
if !((uiNamespace getVariable ["skw_ui_target", objNull]) isKindOf "CAManBase") exitWith {};
player setVariable ["skw_portable_mode", _mode, true];
call skw_ui_fnc_refresh;
