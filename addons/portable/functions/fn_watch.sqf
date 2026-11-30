/*
 * Switches the player's Pocket off when they no longer carry it (given away, dropped from the
 * inventory) or the server no longer allows Pockets. Runs every second on each player.
 */
if (isNull player) exitWith {};
if (((player call skw_core_fnc_getState) select 0) == "") exitWith {};
if (skw_portable_enabled && {"skw_portable" in items player}) exitWith {};
// Placed or picked up just now: the item and the station are still on their way.
if (([time, serverTime] select isMultiplayer) < (player getVariable ["skw_portable_graceUntil", -1])) exitWith {};
// Ask once, then give the server a moment to answer.
if (time < skw_portable_offSent + 3) exitWith {};

skw_portable_offSent = time;
player call skw_core_fnc_turnOff;
