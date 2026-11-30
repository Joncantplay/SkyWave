class CfgPatches {
    class skw_compat_tfar {
        name = "SkyWave - TFAR compatibility";
        author = "Joncantplay";
        url = "https://github.com/Joncantplay/SkyWave";
        units[] = {};
        weapons[] = {};
        requiredVersion = 2.20;
        requiredAddons[] = {"skw_audio", "tfar_core"};
        // Loaded only when Task Force Radio is present.
        skipWhenMissingDependencies = 1;
    };
};

class Extended_PostInit_EventHandlers {
    class skw_compat_tfar {
        init = "call compileScript ['\z\skw\addons\compat_tfar\XEH_postInit.sqf']";
    };
};
