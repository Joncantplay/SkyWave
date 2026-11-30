// Task Force Radio: tells SkyWave when there is radio traffic for this player, so the iWave
// can play quieter meanwhile (setting "Lower iWave during radio traffic").
// - TFAR_event_OnTangent: the player presses or releases a radio's talk key.
// - TFAR_event_OnRadioReceive: TFAR's plugin hears another player over the radio here.
if (!hasInterface) exitWith {};

skw_compat_tfar_transmitting = false;
skw_compat_tfar_receiving = [];

skw_compat_tfar_update = {
    skw_compat_tfar_receiving = skw_compat_tfar_receiving select {!isNull _x};
    skw_audio_trafficSources set ["tfar", skw_compat_tfar_transmitting || {skw_compat_tfar_receiving isNotEqualTo []}];
};

["TFAR_event_OnTangent", {
    params ["", "", "", "", ["_down", false]];
    skw_compat_tfar_transmitting = _down;
    call skw_compat_tfar_update;
}] call CBA_fnc_addEventHandler;

["TFAR_event_OnRadioReceive", {
    params [["_unit", objNull], ["_receiving", false]];
    if (_receiving) then {
        skw_compat_tfar_receiving pushBackUnique _unit;
    } else {
        skw_compat_tfar_receiving deleteAt (skw_compat_tfar_receiving find _unit);
    };
    call skw_compat_tfar_update;
}] call CBA_fnc_addEventHandler;
