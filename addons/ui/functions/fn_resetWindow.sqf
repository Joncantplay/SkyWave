/*
 * Puts the radio window and the station manager back in the middle of the screen at their
 * normal size, e.g. after one got dragged somewhere awkward. Also applies to open windows.
 */
private _radio = call skw_ui_fnc_defaultWindow;
private _pocket = [skw_ui_pocketSize, [0, 0]] call skw_ui_fnc_defaultWindow;
skw_ui_window = [_radio, _pocket] select (skw_ui_kind == "pocket");
skw_ui_managerWindow = [skw_ui_managerSize, [0, 0]] call skw_ui_fnc_defaultWindow;
profileNamespace setVariable ["skw_ui_window", _radio];
profileNamespace setVariable ["skw_ui_pocketWindow", _pocket];
profileNamespace setVariable ["skw_ui_managerWindow", skw_ui_managerWindow];
saveProfileNamespace;
call skw_ui_fnc_layout;
call skw_ui_fnc_managerLayout;
