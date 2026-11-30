/*
 * Ends moving or resizing a window.
 */
private _dragged = skw_ui_drag isNotEqualTo [];
skw_ui_drag = [];
if (skw_ui_dragPfh >= 0) then {
    [skw_ui_dragPfh] call CBA_fnc_removePerFrameHandler;
    skw_ui_dragPfh = -1;
};

// The radio or iWave window was moved or resized: let the snow fall again in its new place,
// and fit the station names to the list's new width.
private _display = uiNamespace getVariable ["skw_ui_display", displayNull];
if (_dragged && {!isNull _display}) then {
    call skw_ui_fnc_fillStations;
};
if (_dragged && {!isNull (uiNamespace getVariable ["skw_ui_managerDisplay", displayNull])}) then {
    call skw_ui_fnc_managerFill;
};
if (_dragged && {!isNull _display} && {skw_ui_designEffect == "snow"}) then {
    for "_idc" from 1900 to 1917 do {
        (_display displayCtrl _idc) ctrlShow true;
    };
    [_display, true] call skw_ui_fnc_snow;
};
