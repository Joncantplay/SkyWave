/*
 * The server handed this player a Pocket they picked up: put it in the inventory, or back on
 * the ground if there is no room after all.
 */
if (!hasInterface || {!alive player}) exitWith {};

// The station is already on the player; do not switch it off until the item arrived.
skw_portable_offSent = time;
if (player canAdd "skw_portable") then {
    player addItem "skw_portable";
} else {
    (localize "STR_skw_portable_noRoom") call skw_audio_fnc_hint;
    [player, getPosASL player, getDir player] remoteExecCall ["skw_portable_fnc_serverPlace", 2];
};
