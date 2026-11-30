/*
 * Server: a player picks up a placed Pocket. Only the first one to ask gets it.
 *
 * Arguments:
 * 0: Player <OBJECT>
 * 1: Placed Pocket <OBJECT>
 */
params [["_unit", objNull, [objNull]], ["_object", objNull, [objNull]]];

if (!isServer || {isNull _unit} || {isNull _object} || {!alive _unit}) exitWith {};
if (isMultiplayer && {remoteExecutedOwner != 0} && {owner _unit != remoteExecutedOwner}) exitWith {};
if (typeOf _object != "skw_portable_placed" || {(_unit distance _object) > 5}) exitWith {};
if (_object getVariable ["skw_portable_taken", false]) exitWith {};
_object setVariable ["skw_portable_taken", true];

(_object call skw_core_fnc_getState) params ["_station", "_volume", "_label"];
// Removed a moment later, so every machine sees the station arrive on the player first.
[{deleteVehicle _this}, _object, 2] call CBA_fnc_waitAndExecute;
_object hideObjectGlobal true;

// Back in the pocket it plays through the headphones. Players who heard it on the ground
// keep their running stream (see skw_audio_fnc_update), so the player does not wait for it.
_unit setVariable ["skw_portable_mode", "headphones", true];
_unit setVariable ["skw_audio_from", _object, true];
// The item reaches the player a moment after the station: play on meanwhile.
_unit setVariable ["skw_portable_graceUntil", ([time, serverTime] select isMultiplayer) + 5, true];
if (_station != "") then {
    [_unit, _station, _volume, _label] call skw_core_fnc_applyState;
    [_object, ""] call skw_core_fnc_applyState;
};
[] remoteExecCall ["skw_portable_fnc_onPickedUp", _unit];
