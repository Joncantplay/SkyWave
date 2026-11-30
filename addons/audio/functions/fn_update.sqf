/*
 * Runs every 50 ms: decides which radios are in range, starts and stops them in the
 * extension, and sends listener and radio positions for 3D audio.
 */
#define POCKET_ITEM "skw_portable"

if (!skw_audio_available) exitWith {};

(call skw_audio_fnc_listener) params ["_listenerPos", "_forward", "_up"];

private _master = skw_audio_masterVolume * skw_audio_volumeBoost * soundVolume;
if (skw_audio_muteUnfocused && {!isGameFocused}) then {
    _master = 0;
};

// Sitting in a closed vehicle muffles every radio outside of it.
// cameraOn returns the vehicle when seated, we need the unit.
private _inZeus = !isNull curatorCamera;
private _listenerUnit = [focusOn, player] select (isNull focusOn);
private _listenerVehicle = vehicle _listenerUnit;
private _listenerMuffle = 0;
if (!_inZeus && {_listenerVehicle != _listenerUnit} && {!isTurnedOut _listenerUnit} && {_listenerVehicle call skw_audio_fnc_isClosed}) then {
    _listenerMuffle = 0.6;
};

private _range = skw_audio_range;
// Radio traffic (TFAR, ACRE): iWaves play quieter meanwhile, if the player wants that.
private _duck = if (missionNamespace getVariable ["skw_portable_duck", false] && {(values skw_audio_trafficSources) findIf {_x} >= 0}) then {
    1 - (missionNamespace getVariable ["skw_portable_duckAmount", 0.7])
} else {1};
// Same clock on every machine in multiplayer (for the iWave's hand-over time).
private _now = [time, serverTime] select isMultiplayer;
private _wanted = createHashMap;
private _sources = [];

{
    private _object = _x;
    if (!alive _object) then {continue};
    // Just handed its stream to a placed or picked up iWave (below): stays silent meanwhile.
    // Unless the stream comes straight back to it (an iWave placed and picked up again within
    // a moment): then it takes the stream back below.
    if (time < (_object getVariable ["skw_audio_handoverUntil", -1]) && {
        ((_object getVariable ["skw_audio_from", objNull]) getVariable ["skw_audio_id", ""]) == ""
    }) then {continue};

    (_object call skw_core_fnc_getState) params ["_station", "_volume"];
    // The player's own volume for this radio, if they chose one.
    private _ownVolume = _object getVariable ["skw_audio_ownVolume", -1];
    if (_ownVolume >= 0) then {
        _volume = _ownVolume;
    };
    private _url = _station call skw_core_fnc_stationUrl;
    if (_url == "") then {continue};
    // Muted for this player: don't even download it. Engine off is the exception, the
    // stream keeps running at zero volume so it comes back instantly.
    private _muteReason = [_object, _station] call skw_audio_fnc_muteReason;
    if (_muteReason != "" && {_muteReason != "engine"}) then {continue};
    if (_muteReason == "engine") then {
        _volume = 0;
    };

    // An iWave a player carries: only while they still hold the item. With headphones only
    // that player hears it (in stereo); through the speaker everyone hears it in 3D, the
    // player too, coming from where it is carried.
    private _pocket = _object isKindOf "CAManBase";
    private _ownPocket = _pocket && {_object == _listenerUnit};
    private _headphones = _pocket && {(_object getVariable ["skw_portable_mode", "headphones"]) == "headphones"};
    private _sourceRange = _range;
    if (_pocket) then {
        // Just placed or picked up, the item and the station arrive one after the other: the
        // stream keeps running for a moment, so it can be handed over without reconnecting.
        if (!(POCKET_ITEM in items _object) && {_now > (_object getVariable ["skw_portable_graceUntil", -1])}) then {continue};
        if (!_ownPocket && {_headphones}) then {continue};
    };
    // An iWave, carried or placed, is heard as far as its speaker range.
    if (_pocket || {_object isKindOf "skw_portable_placed"}) then {
        _sourceRange = missionNamespace getVariable ["skw_portable_range", 25];
    };
    // Your own carried iWave, or every carried one (setting), plays quieter during radio traffic.
    if (_ownPocket || {_pocket && {(missionNamespace getVariable ["skw_portable_duckWhich", 0]) == 1}}) then {
        _volume = _volume * _duck;
    };

    // An iWave was just placed or picked up: keep playing the stream this machine already
    // plays for its previous holder, instead of connecting again.
    if ((_object getVariable ["skw_audio_id", ""]) == "") then {
        private _from = _object getVariable ["skw_audio_from", objNull];
        private _fromId = _from getVariable ["skw_audio_id", ""];
        if (_fromId != "" && {((skw_audio_playing getOrDefault [_fromId, [objNull, ""]]) select 1) == _url}) then {
            _object setVariable ["skw_audio_id", _fromId];
            _object setVariable ["skw_audio_handoverUntil", -1];
            _from setVariable ["skw_audio_id", ""];
            _from setVariable ["skw_audio_handoverUntil", time + 3];
            skw_audio_playing set [_fromId, [_object, _url]];
        };
    };

    private _id = _object call skw_audio_fnc_sourceId;
    private _position = getPosASLVisual _object;
    // Carried iWave: where it is carried, like a real pocket. Uniform: the right hip; vest:
    // the left of the chest, a little in front; backpack: behind the back, a little muffled.
    // Follows the body, also when crouching or lying down.
    private _bagMuffle = 0;
    private _oneEar = false;
    if (_pocket) then {
        // [bone, metres to the right, metres forward, muffle]
        (switch (true) do {
            case (POCKET_ITEM in backpackItems _object): {["spine3", 0, -0.3, 0.25]};
            case (POCKET_ITEM in vestItems _object): {["spine3", -0.15, 0.15, 0.05]};
            default {["pelvis", 0.2, 0.05, 0.1]};
        }) params ["_bone", "_side", "_front", "_muffle"];
        _bagMuffle = _muffle;
        private _local = _object selectionPosition _bone;
        if (_local isEqualTo [0, 0, 0]) then {
            _local = [0, 0, 1.1];
        };
        private _dir = vectorDirVisual _object;
        private _rightOfBody = vectorNormalized (_dir vectorCrossProduct [0, 0, 1]);
        _position = (_object modelToWorldVisualWorld _local)
            vectorAdd (_rightOfBody vectorMultiply _side)
            vectorAdd (_dir vectorMultiply _front);
    };
    // Some extra range for radios already playing, otherwise they flicker at the edge.
    private _limit = [_sourceRange, _sourceRange + ([25, 5] select _pocket)] select (_id in skw_audio_playing);
    if ((_listenerPos distance _position) > _limit) then {continue};

    // Inside: the listener sits in this vehicle, or hears their own iWave through headphones.
    // (On foot "vehicle player" is the player, so a carried iWave is never a vehicle here.)
    private _inside = !_inZeus && {(_listenerVehicle == _object && {!_pocket}) || {_ownPocket && _headphones}};
    // Headphones on one ear only: a mono source just beside the head on that side, which the
    // mixer pans fully to that ear; a little quieter, so it is as loud as both ears together.
    private _ear = missionNamespace getVariable ["skw_portable_ear", 0];
    if (_inside && {_ownPocket} && {_ear > 0}) then {
        _inside = false;
        private _right = vectorNormalized (_forward vectorCrossProduct _up);
        _position = _listenerPos vectorAdd (_right vectorMultiply ([0, -0.6, 0.6] select _ear));
        _volume = _volume * 0.84;
        _oneEar = true;
    };
    // Own vehicle: stereo, or a speaker at the front of the cabin (setting). In third person
    // the speaker is placed relative to the camera instead of the head, sounds the same.
    private _stereo = _inside;
    if (_inside && {!_pocket} && {
        skw_audio_vehicle3D == 2 || {skw_audio_vehicle3D == 1 && {_object isKindOf "LandVehicle" || {_object isKindOf "Ship"}}}
    }) then {
        _stereo = false;
        _position = _object call skw_audio_fnc_cabinSpeaker;
        if !(cameraView in ["INTERNAL", "GUNNER"]) then {
            private _head = eyePos _listenerUnit;
            _position = _listenerPos vectorAdd (_position vectorDiff _head);
        };
    };
    private _muffle = 0;
    if (!_inside) then {
        // A Pocket inside a closed vehicle is muffled for everyone outside of that vehicle.
        private _shell = [_object, vehicle _object] select _pocket;
        if (_shell != _listenerVehicle && {_shell call skw_audio_fnc_isClosed}) then {
            _muffle = 0.6;
        };
        if (!_pocket || {_shell != _listenerVehicle}) then {
            _muffle = (_muffle + _listenerMuffle) min 0.9;
        };
    };
    if (!_inside && {_pocket}) then {
        _muffle = (_muffle + _bagMuffle) min 0.9;
    };
    if (_oneEar) then {
        _muffle = 0;
    };

    _wanted set [_id, [_object, _url]];
    _sources pushBack ([
        _id,
        (_position select 0) toFixed 2,
        (_position select 1) toFixed 2,
        (_position select 2) toFixed 2,
        _volume toFixed 3,
        _muffle toFixed 2,
        [0, 1] select _stereo,
        _sourceRange toFixed 0
    ] joinString "|");
} forEach (call skw_core_fnc_getActiveRadios);

// Stop radios that were switched off or left the range.
{
    if !(_x in _wanted) then {
        "skywave" callExtension ["stop", [_x]];
        skw_audio_playing deleteAt _x;
        skw_audio_status deleteAt _x;
        skw_audio_titles deleteAt _x;
    };
} forEach (keys skw_audio_playing);

// Start new radios and retune changed ones.
{
    _y params ["_object", "_url"];
    if (((skw_audio_playing getOrDefault [_x, [objNull, ""]]) select 1) != _url) then {
        "skywave" callExtension ["play", [_x, _url]];
        skw_audio_playing set [_x, [_object, _url]];
        // A new station: forget the old one's title, cover and status.
        skw_audio_titles deleteAt _x;
        skw_audio_status deleteAt _x;
    };
} forEach _wanted;

private _listener = (_listenerPos + _forward + _up) apply {_x toFixed 3};
"skywave" callExtension ["frame", [_listener joinString ",", _master toFixed 3, _sources joinString ";"]];
