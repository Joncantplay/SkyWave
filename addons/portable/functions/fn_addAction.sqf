/*
 * Makes sure the player has the "iWave" entry in the action menu (shown while they
 * carry a Pocket). Added again when a mission removed it or moved the player into another
 * unit, like the radio entry (skw_ui_fnc_addAction).
 */
private _unit = player;
if (isNull _unit) exitWith {};

if (
    _unit isEqualTo skw_portable_actionUnit
    && {skw_portable_actionId in actionIDs _unit}
) exitWith {};

if (!isNull skw_portable_actionUnit && {skw_portable_actionUnit isNotEqualTo _unit}) then {
    skw_portable_actionUnit removeAction skw_portable_actionId;
};

skw_portable_actionUnit = _unit;
skw_portable_actionId = _unit addAction [
    localize "STR_skw_portable_action",
    {call skw_ui_fnc_openPocket},
    nil,
    0.45,
    false,
    true,
    "",
    "skw_ui_scrollAction && {skw_portable_enabled} && {_this == _target} && {'skw_portable' in items _this}"
];
