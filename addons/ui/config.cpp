class CfgPatches {
    class skw_ui {
        name = "SkyWave - User Interface";
        author = "Joncantplay";
        url = "https://github.com/Joncantplay/SkyWave";
        units[] = {};
        weapons[] = {};
        // 2.20 brought the browser control used to show station logos.
        requiredVersion = 2.20;
        requiredAddons[] = {"skw_audio", "A3_Ui_F"};
    };
};

class Extended_PreInit_EventHandlers {
    class skw_ui {
        init = "call compileScript ['\z\skw\addons\ui\XEH_preInit.sqf']";
    };
};

class Extended_PostInit_EventHandlers {
    class skw_ui {
        init = "call compileScript ['\z\skw\addons\ui\XEH_postInit.sqf']";
    };
};

class CfgFunctions {
    class skw_ui {
        tag = "skw_ui";
        class ui {
            file = "\z\skw\addons\ui\functions";
            class actionTarget {};
            class addAction {};
            class addDragHandles {};
            class buttonHover {};
            class canOpen {};
            class copyTitle {};
            class defaultWindow {};
            class design {};
            class designApply {};
            class fieldTooltip {};
            class fillGenres {};
            class fillStations {};
            class fitText {};
            class textWidth {};
            class keyStation {};
            class keyVolume {};
            class layout {};
            class layoutWindow {};
            class lights {};
            class markSelected {};
            class listStations {};
            class managerClose {};
            class managerDelete {};
            class managerFill {};
            class managerLayout {};
            class managerNew {};
            class managerSave {};
            class managerSelect {};
            class managerShow {};
            class managerToggle {};
            class managerWrite {};
            class onClose {};
            class onDrag {};
            class onFavourite {};
            class onFreeOnly {};
            class onGenre {};
            class onHistory {};
            class onHistorySelected {};
            class onMute {};
            class onPlayUrl {};
            class onPocketEar {};
            class onPocketMode {};
            class onPocketPlace {};
            class onPower {};
            class onRandom {};
            class onRetry {};
            class onSearch {};
            class onSort {};
            class onStep {};
            class onStreamer {};
            class onStationSelected {};
            class onVolumeChanged {};
            class onVolumeShared {};
            class open {};
            class openForPlayer {};
            class openPocket {};
            class placeSortArrow {};
            class playRecord {};
            class refresh {};
            class renderLabel {};
            class resetWindow {};
            class setButton {};
            class showButton {};
            class showListMode {};
            class snow {};
            class startDrag {};
            class stopDrag {};
        };
    };
};

// Layout grid: 40 x 25 cells, centred, same proportions as the vanilla UI grid.
#define GRID_W (((safezoneW / safezoneH) min 1.2) / 40)
#define GRID_H ((((safezoneW / safezoneH) min 1.2) / 1.2) / 25)
#define GRID_X (safezoneX + (safezoneW - ((safezoneW / safezoneH) min 1.2)) / 2)
#define GRID_Y (safezoneY + (safezoneH - (((safezoneW / safezoneH) min 1.2) / 1.2)) / 2)
// Positions are expressions the game evaluates at runtime, so they are written as strings.
#define QUOTE(var) #var
#define POS_X(n) QUOTE(GRID_X + (n) * GRID_W)
#define POS_Y(n) QUOTE(GRID_Y + (n) * GRID_H)
#define SIZE_W(n) QUOTE((n) * GRID_W)
#define SIZE_H(n) QUOTE((n) * GRID_H)

#define ST_MULTI 16
#define COLOR_PANEL {0.06, 0.065, 0.075, 0.95}
#define COLOR_HEADER {0.1, 0.105, 0.12, 1}
#define COLOR_ACCENT {0.96, 0.58, 0.16, 1}
#define COLOR_CARD {0.13, 0.135, 0.15, 0.9}
#define COLOR_FIELD {0, 0, 0, 0.4}
#define COLOR_MUTED {0.62, 0.64, 0.68, 1}
// Highlight of the selected row in lists: neutral, so it suits every design (the game only
// takes it from the dialog, a design cannot change it).
#define COLOR_SELECT {1, 1, 1, 0.22}

class RscText;
class RscButton;
class RscEdit;
class RscPicture;
class RscListNBox;
class RscListBox;
class RscXSliderH;
class RscCheckBox;
class RscCombo;
class RscStructuredText;

class skw_ui_button: RscButton {
    colorBackground[] = {0.18, 0.185, 0.2, 1};
    colorBackgroundActive[] = COLOR_ACCENT;
    colorFocused[] = {0.24, 0.245, 0.26, 1};
    colorText[] = {1, 1, 1, 1};
    sizeEx = SIZE_H(0.9);
};

// Buttons with an icon: a background, a label (icon and text, see skw_ui_fnc_setButton) and an
// invisible button on top that takes the clicks. The idcs follow one rule: background = button
// idc + 40, label = button idc + 50 (see ICON_BUTTON).
class skw_ui_buttonBack: RscText {
    text = "";
    colorBackground[] = {0.18, 0.185, 0.2, 1};
};
class skw_ui_buttonLabel: RscStructuredText {
    text = "";
    size = SIZE_H(1);
    colorBackground[] = {0, 0, 0, 0};
    class Attributes {
        font = "RobotoCondensed";
        color = "#ffffff";
        align = "center";
        valign = "middle";
        shadow = 0;
    };
};

// Looks of the radio window, the iWave window and the station manager, chosen per player in
// the setting "Window design". Other mods can add their own: see docs/designs.md.
class CfgSkywaveDesigns {
    class skw_default {
        displayName = "$STR_skw_ui_designDefault";
        order = 0;
        // "default": control bar with icons; "legacy": the radio window up to 1.1.
        layout = "default";
        header = "\z\skw\addons\ui\data\header_ca.paa";
        accentLine = "\z\skw\addons\ui\data\accent_ca.paa";
        logo = "\z\skw\addons\ui\data\logo_white_ca.paa";
        colorPanel[] = COLOR_PANEL;
        colorCard[] = COLOR_CARD;
        colorField[] = COLOR_FIELD;
        colorButton[] = {0.18, 0.185, 0.2, 1};
        colorAccent[] = COLOR_ACCENT;
        colorMuted[] = COLOR_MUTED;
        // "" or "snow".
        effect = "";
        // Picture over the top left corner of the window, "" for none.
        decoration = "";
        // Grid cells the logo and title move right, to make room for the decoration.
        titleOffset = 0;
        // 1: blinking fairy lights along the title bar.
        lights = 0;
    };
    class skw_legacy: skw_default {
        displayName = "$STR_skw_ui_designLegacy";
        order = 1;
        layout = "legacy";
        header = "\z\skw\addons\ui\data\header_legacy_ca.paa";
        accentLine = "\z\skw\addons\ui\data\accent_legacy_ca.paa";
    };
    class skw_christmas: skw_default {
        displayName = "$STR_skw_ui_designChristmas";
        order = 2;
        header = "\z\skw\addons\ui\data\header_christmas_ca.paa";
        accentLine = "\z\skw\addons\ui\data\accent_christmas_ca.paa";
        colorPanel[] = {0.05, 0.065, 0.085, 0.95};
        colorCard[] = {0.11, 0.13, 0.16, 0.9};
        colorButton[] = {0.15, 0.165, 0.19, 1};
        colorAccent[] = {0.9, 0.24, 0.24, 1};
        effect = "snow";
        decoration = "\z\skw\addons\ui\data\hat_ca.paa";
        titleOffset = 0.25;
        lights = 1;
    };
};

#include "radio.hpp"

#include "manager.hpp"

#include "pocket.hpp"
