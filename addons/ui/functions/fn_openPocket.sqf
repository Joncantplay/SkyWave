/*
 * Opens the window of the iWave the player carries.
 *
 * Return: true if the player carries one <BOOL>
 */
if (!alive player || {!("skw_portable" in items player)}) exitWith {false};
if !(missionNamespace getVariable ["skw_portable_enabled", false]) exitWith {
    (localize "STR_skw_ui_pocketDisabled") call skw_audio_fnc_hint;
    true
};
[player, "pocket"] call skw_ui_fnc_open;
true
