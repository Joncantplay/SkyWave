/*
 * Opens the radio the player sits in or looks at, if allowed, else the iWave they carry.
 */
private _target = call skw_ui_fnc_actionTarget;
// No radio in reach: the iWave, if the player carries one.
if (isNull _target) exitWith {
    call skw_ui_fnc_openPocket;
};
_target call skw_ui_fnc_open;
