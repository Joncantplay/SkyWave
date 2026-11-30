class CfgPatches {
    class skw_compat_acre {
        name = "SkyWave - ACRE2 compatibility";
        author = "Joncantplay";
        url = "https://github.com/Joncantplay/SkyWave";
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.20;
        requiredAddons[] = {"skw_audio", "acre_main"};
        // Loaded only when ACRE2 is present.
        skipWhenMissingDependencies = 1;
    };
};

class Extended_PostInit_EventHandlers {
    class skw_compat_acre {
        init = "call compileScript ['\z\skw\addons\compat_acre\XEH_postInit.sqf']";
    };
};
