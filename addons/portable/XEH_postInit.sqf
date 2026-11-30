if (isServer) then {
    // A player who dies drops silent: their Pocket stops playing.
    addMissionEventHandler ["EntityKilled", {
        params ["_unit"];
        if (_unit isKindOf "CAManBase" && {((_unit call skw_core_fnc_getState) select 0) != ""}) then {
            [_unit, ""] call skw_core_fnc_applyState;
        };
    }];
};

if (!hasInterface) exitWith {};

// Every second: keeps the "iWave" action menu entry in place and switches the
// Pocket off once the player no longer carries it.
[{
    call skw_portable_fnc_addAction;
    call skw_portable_fnc_watch;
}, 1] call CBA_fnc_addPerFrameHandler;
