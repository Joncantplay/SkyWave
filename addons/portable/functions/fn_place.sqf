/*
 * Puts the player's Pocket on the ground in front of them. The server turns it into a radio
 * object that keeps playing the same station.
 */
if (!alive player || {!("skw_portable" in items player)}) exitWith {};
if (!isNull objectParent player) exitWith {
    (localize "STR_skw_portable_notInVehicle") call skw_audio_fnc_hint;
};

// Half a step in front of the feet, so it also lands on the floor inside buildings.
private _position = (getPosASL player) vectorAdd ((vectorDir player) vectorMultiply 0.6);
// Everyone keeps playing the iWave a moment longer, until the placed one takes its stream.
player setVariable ["skw_portable_graceUntil", ([time, serverTime] select isMultiplayer) + 4, true];
player removeItem "skw_portable";
// The station moves to the placed Pocket; do not switch it off in the meantime.
skw_portable_offSent = time;
[player, _position, getDir player] remoteExecCall ["skw_portable_fnc_serverPlace", 2];
