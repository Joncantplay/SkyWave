// Station manager: edit the personal and the server-wide station lists, and switch
// built-in stations off. Positions and font sizes come from skw_ui_managerTable
// (skw_ui_fnc_managerLayout), so the window can be moved and resized like the radio window.
class skw_ui_manager {
    idd = 72101;
    movingEnable = 0;
    onLoad = "uiNamespace setVariable ['skw_ui_managerDisplay', _this select 0]";
    onUnload = "call skw_ui_fnc_managerClose";

    class controlsBackground {
        class Panel: RscText {
            idc = 2010;
            PLACEHOLDER;
            colorBackground[] = COLOR_PANEL;
        };
        // Title bar like the radio window's, in the current design (skw_ui_fnc_designApply).
        class HeaderBackground: RscPicture {
            idc = 2030;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\header_ca.paa";
        };
        class HeaderLogo: RscPicture {
            idc = 2031;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\logo_white_ca.paa";
            colorText[] = {1, 1, 1, 1};
        };
        class Header: RscText {
            idc = 2000;
            PLACEHOLDER;
            text = "$STR_skw_ui_managerTitle";
            colorBackground[] = {0, 0, 0, 0};
            shadow = 1;
        };
        class AccentLine: RscPicture {
            idc = 2011;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\accent_ca.paa";
        };
        class NameLabel: RscText {
            idc = 2012;
            PLACEHOLDER;
            text = "$STR_skw_ui_name";
            colorText[] = COLOR_MUTED;
        };
        class UrlLabel: RscText {
            idc = 2013;
            PLACEHOLDER;
            text = "$STR_skw_ui_streamUrl";
            colorText[] = COLOR_MUTED;
        };
        class GenreLabel: RscText {
            idc = 2014;
            PLACEHOLDER;
            text = "$STR_skw_ui_genreOptional";
            colorText[] = COLOR_MUTED;
        };
        class LogoLabel: RscText {
            idc = 2015;
            PLACEHOLDER;
            text = "$STR_skw_ui_logoOptional";
            colorText[] = COLOR_MUTED;
        };
        class FreeLabel: RscText {
            idc = 2016;
            PLACEHOLDER;
            text = "$STR_skw_ui_copyrightFree";
        };
        class GripPicture: RscPicture {
            idc = 2021;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\grip_ca.paa";
        };
        // Fairy lights of designs with lights = 1 (skw_ui_fnc_lights), hanging from the line
        // below the title bar: over the background, below texts and buttons.
        class LightWire0: RscPicture {
            idc = 1950;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire1: RscPicture {
            idc = 1951;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire2: RscPicture {
            idc = 1952;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire3: RscPicture {
            idc = 1953;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire4: RscPicture {
            idc = 1954;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire5: RscPicture {
            idc = 1955;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire6: RscPicture {
            idc = 1956;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire7: RscPicture {
            idc = 1957;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire8: RscPicture {
            idc = 1958;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire9: RscPicture {
            idc = 1959;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire10: RscPicture {
            idc = 1960;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire11: RscPicture {
            idc = 1961;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire12: RscPicture {
            idc = 1962;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire13: RscPicture {
            idc = 1963;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire14: RscPicture {
            idc = 1964;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire15: RscPicture {
            idc = 1965;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire16: RscPicture {
            idc = 1966;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire17: RscPicture {
            idc = 1967;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire18: RscPicture {
            idc = 1968;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire19: RscPicture {
            idc = 1969;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire20: RscPicture {
            idc = 1970;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire21: RscPicture {
            idc = 1971;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire22: RscPicture {
            idc = 1972;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightWire23: RscPicture {
            idc = 1973;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_wire_ca.paa";
        };
        class LightBulb0: RscPicture {
            idc = 1974;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb1: RscPicture {
            idc = 1975;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb2: RscPicture {
            idc = 1976;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb3: RscPicture {
            idc = 1977;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb4: RscPicture {
            idc = 1978;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb5: RscPicture {
            idc = 1979;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb6: RscPicture {
            idc = 1980;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb7: RscPicture {
            idc = 1981;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb8: RscPicture {
            idc = 1982;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb9: RscPicture {
            idc = 1983;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb10: RscPicture {
            idc = 1984;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb11: RscPicture {
            idc = 1985;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb12: RscPicture {
            idc = 1986;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb13: RscPicture {
            idc = 1987;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb14: RscPicture {
            idc = 1988;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb15: RscPicture {
            idc = 1989;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb16: RscPicture {
            idc = 1990;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb17: RscPicture {
            idc = 1991;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb18: RscPicture {
            idc = 1992;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb19: RscPicture {
            idc = 1993;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb20: RscPicture {
            idc = 1994;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb21: RscPicture {
            idc = 1995;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb22: RscPicture {
            idc = 1996;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
        class LightBulb23: RscPicture {
            idc = 1997;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\lights_bulb_ca.paa";
        };
    };

    class controls {
        // Invisible handle over the title bar: drag to move the window.
        class HeaderDrag: skw_ui_clickable {
            idc = 2017;
            PLACEHOLDER;
        };
        // See-through like the radio window's, so the title bar's picture shows.
        ICON_BUTTON(CloseX,2009,2049,2059,"closeDialog 0","");
        ICON_BUTTON(TabPersonal,2001,2041,2051,"'personal' call skw_ui_fnc_managerShow","");
        ICON_BUTTON(TabServer,2002,2042,2052,"'global' call skw_ui_fnc_managerShow","");
        ICON_BUTTON(TabBuiltin,2004,2044,2054,"'builtin' call skw_ui_fnc_managerShow","");
        class Note: RscText {
            idc = 2003;
            PLACEHOLDER;
            colorText[] = COLOR_MUTED;
        };
        // Several stations can be selected: Ctrl + click adds one, Shift + click a range.
        // Name on the left, genre on the right.
        class List: RscListBox {
            idc = 2100;
            PLACEHOLDER;
            style = 32;
            colorBackground[] = COLOR_FIELD;
            // White text also on selected rows (the highlight is a light band).
            colorSelect[] = {1, 1, 1, 1};
            colorSelect2[] = {1, 1, 1, 1};
            colorSelectRight[] = {1, 1, 1, 1};
            colorSelect2Right[] = {1, 1, 1, 1};
            colorSelectBackground[] = COLOR_SELECT;
            colorSelectBackground2[] = COLOR_SELECT;
            onLBSelChanged = "_this call skw_ui_fnc_managerSelect";
        };
        // Input fields show their whole text as tooltip (skw_ui_fnc_fieldTooltip).
        class Name: RscEdit {
            idc = 2201;
            PLACEHOLDER;
            onKeyUp = "(_this select 0) call skw_ui_fnc_fieldTooltip";
        };
        class Url: RscEdit {
            idc = 2202;
            PLACEHOLDER;
            onKeyUp = "(_this select 0) call skw_ui_fnc_fieldTooltip";
        };
        class Genre: RscEdit {
            idc = 2203;
            PLACEHOLDER;
            onKeyUp = "(_this select 0) call skw_ui_fnc_fieldTooltip";
        };
        class Logo: RscEdit {
            idc = 2204;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_logoTooltip";
            skw_tooltip = "STR_skw_ui_logoTooltip";
            onKeyUp = "(_this select 0) call skw_ui_fnc_fieldTooltip";
        };
        class Free: RscCheckBox {
            idc = 2205;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_copyrightFreeTooltip";
        };
        ICON_BUTTON(New,2301,2341,2351,"call skw_ui_fnc_managerNew","");
        ICON_BUTTON(Save,2302,2342,2352,"call skw_ui_fnc_managerSave","");
        ICON_BUTTON(Delete,2303,2343,2353,"call skw_ui_fnc_managerDelete","");
        ICON_BUTTON(Toggle,2306,2346,2356,"call skw_ui_fnc_managerToggle","");
        class Message: RscText {
            idc = 2304;
            PLACEHOLDER;
            style = ST_MULTI;
            lineSpacing = 1;
            colorText[] = COLOR_ACCENT;
        };
        ICON_BUTTON(Close,2305,2345,2355,"closeDialog 0","");
        // Invisible handles on the right and bottom edge and over the grip: drag to resize.
        class EdgeRight: skw_ui_clickable {
            idc = 2018;
            PLACEHOLDER;
        };
        class EdgeBottom: skw_ui_clickable {
            idc = 2019;
            PLACEHOLDER;
        };
        class Grip: skw_ui_clickable {
            idc = 2020;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_resizeHint";
        };
        // Over the top left corner, e.g. the Christmas hat (design decoration).
        class Decoration: RscPicture {
            idc = 2039;
            PLACEHOLDER;
            text = "";
        };
    };
};
