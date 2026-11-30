// ACRE2: tells SkyWave when there is radio traffic for this player, so the iWave can play
// quieter meanwhile (setting "Lower iWave during radio traffic").
// - acre_startedSpeaking / acre_stoppedSpeaking: the player starts or stops talking, on the
//   radio or not.
// - acre_remoteStartedSpeaking / acre_remoteStoppedSpeaking: another player starts or stops
//   talking; with a radio ID it is on the radio.
if (!hasInterface) exitWith {};

skw_compat_acre_transmitting = false;
skw_compat_acre_receiving = [];

skw_compat_acre_update = {
    skw_compat_acre_receiving = skw_compat_acre_receiving select {!isNull _x};
    skw_audio_trafficSources set ["acre", skw_compat_acre_transmitting || {skw_compat_acre_receiving isNotEqualTo []}];
};

["acre_startedSpeaking", {
    params [["_unit", objNull], ["_onRadio", false]];
    if (_unit != player) exitWith {};
    skw_compat_acre_transmitting = _onRadio isEqualTo true;
    call skw_compat_acre_update;
}] call CBA_fnc_addEventHandler;

["acre_stoppedSpeaking", {
    params [["_unit", objNull]];
    if (_unit != player) exitWith {};
    skw_compat_acre_transmitting = false;
    call skw_compat_acre_update;
}] call CBA_fnc_addEventHandler;

["acre_remoteStartedSpeaking", {
    params [["_unit", objNull], "", ["_radioId", ""]];
    if (_radioId isEqualType "" && {_radioId != ""}) then {
        skw_compat_acre_receiving pushBackUnique _unit;
        call skw_compat_acre_update;
    };
}] call CBA_fnc_addEventHandler;

["acre_remoteStoppedSpeaking", {
    params [["_unit", objNull]];
    skw_compat_acre_receiving deleteAt (skw_compat_acre_receiving find _unit);
    call skw_compat_acre_update;
}] call CBA_fnc_addEventHandler;
