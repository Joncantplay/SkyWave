/*
 * Picks up a placed Pocket. The server takes the object away and moves its station to the
 * player, then hands the item over (skw_portable_fnc_onPickedUp).
 *
 * Arguments:
 * 0: Placed Pocket <OBJECT>
 */
params [["_object", objNull, [objNull]]];

if !(_object call skw_portable_fnc_canPickUp) exitWith {};
[player, _object] remoteExecCall ["skw_portable_fnc_serverPickUp", 2];
