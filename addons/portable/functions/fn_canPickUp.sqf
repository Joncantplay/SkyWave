/*
 * Whether the player can pick up a placed Pocket: one Pocket per player, with room for it.
 *
 * Arguments:
 * 0: Placed Pocket <OBJECT>
 *
 * Return: <BOOL>
 */
params [["_object", objNull, [objNull]]];

!isNull _object
&& {skw_portable_enabled}
&& {alive player}
&& {isNull objectParent player}
&& {!("skw_portable" in items player)}
&& {player canAdd "skw_portable"}
