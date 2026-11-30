/*
 * Server: creates the placed Pocket and moves the station from the player to it.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: Position <ARRAY> (ASL)
 * 2: Direction <NUMBER>
 */
params [["_unit", objNull, [objNull]], ["_position", [0, 0, 0], [[]], 3], ["_direction", 0, [0]]];

if (!isServer || {isNull _unit}) exitWith {};
// The unit must belong to the machine that sent the request.
if (isMultiplayer && {remoteExecutedOwner != 0} && {owner _unit != remoteExecutedOwner}) exitWith {};
// Not too far from the player (5 m).
if ((_position distance (getPosASL _unit)) > 5) then {
    _position = getPosASL _unit;
};

private _object = createVehicle ["skw_portable_placed", [0, 0, 0], [], 0, "CAN_COLLIDE"];
_object setDir _direction;
_object setPosASL _position;
{
    _x addCuratorEditableObjects [[_object], false];
} forEach allCurators;

(_unit call skw_core_fnc_getState) params ["_station", "_volume", "_label"];
// Players who already hear it keep their running stream (see skw_audio_fnc_update).
_object setVariable ["skw_audio_from", _unit, true];
if (_station != "") then {
    [_object, _station, _volume, _label] call skw_core_fnc_applyState;
    [_unit, "", _volume] call skw_core_fnc_applyState;
};
