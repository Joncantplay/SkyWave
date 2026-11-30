class CfgPatches {
    class skw_portable {
        name = "SkyWave - Pocket";
        author = "Joncantplay";
        url = "https://github.com/Joncantplay/SkyWave";
        units[] = {"skw_portable_placed"};
        weapons[] = {"skw_portable"};
        requiredVersion = 2.20;
        requiredAddons[] = {"skw_ui", "skw_objects", "cba_main", "A3_Structures_F_Items_Electronics"};
    };
};

class Extended_PreInit_EventHandlers {
    class skw_portable {
        init = "call compileScript ['\z\skw\addons\portable\XEH_preInit.sqf']";
    };
};

class Extended_PostInit_EventHandlers {
    class skw_portable {
        init = "call compileScript ['\z\skw\addons\portable\XEH_postInit.sqf']";
    };
};

// For missions that only allow listed remote calls.
class CfgRemoteExec {
    class Functions {
        class skw_portable_fnc_serverPlace {
            allowedTargets = 2;
        };
        class skw_portable_fnc_serverPickUp {
            allowedTargets = 2;
        };
        class skw_portable_fnc_onPickedUp {
            allowedTargets = 1;
        };
    };
};

class CfgFunctions {
    class skw_portable {
        tag = "skw_portable";
        class pocket {
            file = "\z\skw\addons\portable\functions";
            class addAction {};
            class canPickUp {};
            class onPickedUp {};
            class pickUp {};
            class place {};
            class serverPickUp {};
            class serverPlace {};
            class watch {};
        };
    };
};

// The iWave as an item: carried in uniform, vest or backpack (not a radio slot, so it
// does not get in the way of TFAR or ACRE).
class CfgWeapons {
    class CBA_MiscItem;
    class CBA_MiscItem_ItemInfo;
    class skw_portable: CBA_MiscItem {
        scope = 2;
        scopeArsenal = 2;
        author = "Joncantplay";
        displayName = "$STR_skw_portable_name";
        descriptionShort = "$STR_skw_portable_description";
        picture = "\z\skw\addons\portable\data\pocket_ca.paa";
        class ItemInfo: CBA_MiscItem_ItemInfo {
            mass = 2;
        };
    };
};

// The Pocket put on the ground: a radio like the placed one, which anyone close by can operate
// and pick up again.
class CfgVehicles {
    class Land_MobilePhone_smart_F;
    class skw_portable_placed: Land_MobilePhone_smart_F {
        scope = 2;
        scopeCurator = 2;
        author = "Joncantplay";
        displayName = "$STR_skw_portable_name";
        editorCategory = "EdCat_Things";
        editorSubcategory = "skw_radios";
        skw_radio = 1;
        class UserActions {
            // Its own entry: the general radio entry aims at the object under the crosshair,
            // which misses something this small on the ground.
            class skw_open {
                displayName = "$STR_skw_portable_openPlaced";
                displayNameDefault = "";
                position = "";
                radius = 3;
                priority = 0.5;
                onlyForPlayer = 1;
                showWindow = 0;
                hideOnUse = 1;
                shortcut = "";
                condition = "skw_ui_scrollAction && {cursorObject != this} && {[player, this] call skw_core_fnc_canControl}";
                statement = "this call skw_ui_fnc_open";
            };
            class skw_pickUp {
                displayName = "$STR_skw_portable_pickUp";
                displayNameDefault = "";
                position = "";
                radius = 3;
                priority = 0.4;
                onlyForPlayer = 1;
                showWindow = 0;
                hideOnUse = 1;
                shortcut = "";
                condition = "this call skw_portable_fnc_canPickUp";
                statement = "this call skw_portable_fnc_pickUp";
            };
        };
    };
};
