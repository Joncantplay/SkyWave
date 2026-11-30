/*
 * iWave window, L or R button: headphones only on that ear; the same button again goes back
 * to both ears (the player's setting "iWave headphones").
 *
 * Arguments:
 * 0: 1 = left, 2 = right <NUMBER>
 */
params [["_side", 1, [0]]];

private _ear = [_side, 0] select ((missionNamespace getVariable ["skw_portable_ear", 0]) == _side);
["skw_portable_ear", _ear, "client"] call skw_core_fnc_storeSetting;
call skw_ui_fnc_refresh;
