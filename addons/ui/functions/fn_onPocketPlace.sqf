/*
 * iWave window, button at the bottom: puts the carried iWave on the ground in front of the
 * player (it keeps playing there like a placed radio), or picks up the one on the ground.
 */
private _object = uiNamespace getVariable ["skw_ui_target", objNull];
closeDialog 0;
if (_object isKindOf "skw_portable_placed") exitWith {
    [{_this call skw_portable_fnc_pickUp}, _object] call CBA_fnc_execNextFrame;
};
[{call skw_portable_fnc_place}] call CBA_fnc_execNextFrame;
