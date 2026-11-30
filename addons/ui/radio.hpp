// Radio window. Positions and font sizes are set by skw_ui_fnc_layout from
// skw_ui_layoutTable, so the window can be moved and scaled; the values here are only
// placeholders until the first layout.
#define PLACEHOLDER x = 0; y = 0; w = 0; h = 0

class skw_ui_clickable: RscButton {
    style = 0;
    colorBackground[] = {0, 0, 0, 0};
    colorBackgroundActive[] = {0, 0, 0, 0};
    colorBackgroundDisabled[] = {0, 0, 0, 0};
    colorFocused[] = {0, 0, 0, 0};
    colorShadow[] = {0, 0, 0, 0};
    colorBorder[] = {0, 0, 0, 0};
    colorText[] = {1, 1, 1, 1};
    colorDisabled[] = {1, 1, 1, 1};
    offsetPressedX = 0;
    offsetPressedY = 0;
    text = "";
};

// Takes the clicks of an icon button and lights up its background under the mouse.
class skw_ui_buttonHit: skw_ui_clickable {
    onMouseEnter = "[_this select 0, true] call skw_ui_fnc_buttonHover";
    onMouseExit = "[_this select 0, false] call skw_ui_fnc_buttonHover";
};

// Background, label and clickable button of an icon button (idcs: button + 40, button + 50).
#define ICON_BUTTON(NAME,HIT,BACK,LABEL,CLICK,TIP) \
    class NAME##Back: skw_ui_buttonBack { \
        idc = BACK; \
        PLACEHOLDER; \
    }; \
    class NAME##Label: skw_ui_buttonLabel { \
        idc = LABEL; \
        PLACEHOLDER; \
    }; \
    class NAME: skw_ui_buttonHit { \
        idc = HIT; \
        PLACEHOLDER; \
        tooltip = TIP; \
        onButtonClick = CLICK; \
    }

class skw_ui_radio {
    idd = 72100;
    movingEnable = 0;
    onLoad = "uiNamespace setVariable ['skw_ui_display', _this select 0]";
    onUnload = "call skw_ui_fnc_onClose";

    class controlsBackground {
        class Panel: RscText {
            idc = 1001;
            PLACEHOLDER;
            colorBackground[] = COLOR_PANEL;
        };
        class HeaderBackground: RscPicture {
            idc = 1010;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\header_ca.paa";
        };
        class HeaderLogo: RscPicture {
            idc = 1011;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\logo_white_ca.paa";
            colorText[] = {1, 1, 1, 1};
        };
        class Header: RscText {
            idc = 1000;
            PLACEHOLDER;
            text = "SKYWAVE";
            colorBackground[] = {0, 0, 0, 0};
            shadow = 1;
        };
        class AccentLine: RscPicture {
            idc = 1012;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\accent_ca.paa";
        };
        class Card: RscText {
            idc = 1013;
            PLACEHOLDER;
            colorBackground[] = COLOR_CARD;
        };
        // Snow of designs with the effect "snow" (skw_ui_fnc_snow).
        class Snow0: RscPicture {
            idc = 1900;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow1: RscPicture {
            idc = 1901;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow2: RscPicture {
            idc = 1902;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow3: RscPicture {
            idc = 1903;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow4: RscPicture {
            idc = 1904;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow5: RscPicture {
            idc = 1905;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow6: RscPicture {
            idc = 1906;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow7: RscPicture {
            idc = 1907;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow8: RscPicture {
            idc = 1908;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow9: RscPicture {
            idc = 1909;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow10: RscPicture {
            idc = 1910;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow11: RscPicture {
            idc = 1911;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow12: RscPicture {
            idc = 1912;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow13: RscPicture {
            idc = 1913;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow14: RscPicture {
            idc = 1914;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow15: RscPicture {
            idc = 1915;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow16: RscPicture {
            idc = 1916;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class Snow17: RscPicture {
            idc = 1917;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\snow_ca.paa";
        };
        class PictureFrame: RscText {
            idc = 1014;
            PLACEHOLDER;
            colorBackground[] = COLOR_FIELD;
        };
        class SearchLabel: RscText {
            idc = 1015;
            PLACEHOLDER;
            text = "$STR_skw_ui_search";
            colorText[] = COLOR_MUTED;
        };
        class FavouriteStar: RscPicture {
            idc = 1206;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\star_ca.paa";
            colorText[] = COLOR_MUTED;
        };
        // Sort direction, placed right after the active column's header text.
        class SortArrow: RscPicture {
            idc = 1712;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\sort_up_ca.paa";
            colorText[] = COLOR_ACCENT;
        };
        class GripPicture: RscPicture {
            idc = 1621;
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
        // Gets the focus a moment after a button click so the button stops pulsing.
        // Invisible, zero size, not in the layout table.
        class FocusSink: skw_ui_clickable {
            idc = 1018;
            PLACEHOLDER;
        };
        // Invisible handle over the title bar: drag to move the window.
        class HeaderDrag: skw_ui_clickable {
            idc = 1017;
            PLACEHOLDER;
        };
        ICON_BUTTON(Streamer,1602,1642,1652,"call skw_ui_fnc_onStreamer","$STR_skw_audio_streamerMode_tooltip");
        ICON_BUTTON(CloseX,1601,1641,1651,"closeDialog 0","");
        // Station logos come as embedded images, which only the browser control can show.
        class Logo {
            idc = 1205;
            type = 106;
            style = 0;
            PLACEHOLDER;
            url = "";
            text = "";
            font = "RobotoCondensed";
            sizeEx = 0.03;
            colorText[] = {1, 1, 1, 1};
            colorBackground[] = {0, 0, 0, 0};
        };
        class Picture: RscPicture {
            idc = 1203;
            PLACEHOLDER;
            text = "\A3\ui_f\data\gui\Rsc\RscDisplayArsenal\radio_ca.paa";
        };
        class StationName: RscText {
            idc = 1200;
            PLACEHOLDER;
        };
        // Click to copy the track title.
        class TrackTitle: skw_ui_clickable {
            idc = 1201;
            PLACEHOLDER;
            colorText[] = {0.9, 0.9, 0.92, 1};
            onButtonClick = "'' call skw_ui_fnc_copyTitle";
        };
        class StatusDot: RscText {
            idc = 1204;
            PLACEHOLDER;
            colorBackground[] = COLOR_MUTED;
        };
        class Status: RscText {
            idc = 1202;
            PLACEHOLDER;
            colorText[] = COLOR_MUTED;
        };
        ICON_BUTTON(Retry,1401,1441,1451,"call skw_ui_fnc_onRetry","");
        // Control bar: previous, on/off, next, random, mute for me.
        ICON_BUTTON(Previous,1404,1444,1454,"-1 call skw_ui_fnc_onStep","$STR_skw_ui_keyPrevStation");
        ICON_BUTTON(Power,1400,1440,1450,"call skw_ui_fnc_onPower","");
        ICON_BUTTON(Next,1405,1445,1455,"1 call skw_ui_fnc_onStep","$STR_skw_ui_keyNextStation");
        ICON_BUTTON(Random,1403,1443,1453,"call skw_ui_fnc_onRandom","$STR_skw_ui_random_tooltip");
        ICON_BUTTON(Mute,1402,1442,1452,"call skw_ui_fnc_onMute","");
        class VolumeIcon: RscPicture {
            idc = 1306;
            PLACEHOLDER;
            text = "\z\skw\addons\ui\data\icon_volume_ca.paa";
            colorText[] = COLOR_MUTED;
        };
        class VolumeLabel: RscText {
            idc = 1301;
            PLACEHOLDER;
            style = 1;
        };
        class Volume: RscXSliderH {
            idc = 1300;
            PLACEHOLDER;
            onSliderPosChanged = "_this call skw_ui_fnc_onVolumeChanged";
        };
        // Ticked: the volume is shared with everyone. Unticked: own volume for this radio.
        class VolumeShared: RscCheckBox {
            idc = 1304;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_volumeSharedTooltip";
            onCheckedChanged = "_this call skw_ui_fnc_onVolumeShared";
        };
        class VolumeSharedLabel: RscText {
            idc = 1305;
            PLACEHOLDER;
            text = "$STR_skw_ui_volumeShared";
            tooltip = "$STR_skw_ui_volumeSharedTooltip";
        };
        class Search: RscEdit {
            idc = 1700;
            PLACEHOLDER;
            onKeyUp = "call skw_ui_fnc_onSearch";
        };
        class Genre: RscCombo {
            idc = 1704;
            PLACEHOLDER;
            onLBSelChanged = "_this call skw_ui_fnc_onGenre";
        };
        class FreeOnly: RscCheckBox {
            idc = 1702;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_freeOnlyTooltip";
            onCheckedChanged = "_this call skw_ui_fnc_onFreeOnly";
        };
        class FreeOnlyLabel: RscText {
            idc = 1703;
            PLACEHOLDER;
            text = "$STR_skw_ui_freeOnly";
        };
        class SortStation: skw_ui_clickable {
            idc = 1710;
            PLACEHOLDER;
            colorText[] = COLOR_ACCENT;
            tooltip = "$STR_skw_ui_sortHint";
            onButtonClick = "'name' call skw_ui_fnc_onSort";
        };
        class SortGenre: skw_ui_clickable {
            idc = 1711;
            PLACEHOLDER;
            colorText[] = COLOR_ACCENT;
            tooltip = "$STR_skw_ui_sortHint";
            onButtonClick = "'genre' call skw_ui_fnc_onSort";
        };
        class StationList: RscListNBox {
            idc = 1100;
            PLACEHOLDER;
            columns[] = {0, 0.6};
            drawSideArrows = 0;
            idcLeft = -1;
            idcRight = -1;
            colorBackground[] = COLOR_FIELD;
            colorSelectBackground[] = COLOR_SELECT;
            colorSelectBackground2[] = COLOR_SELECT;
            // While the list has the focus Arma draws the selected row in these colours instead
            // of the accent (skw_ui_fnc_markSelected): white, not black.
            colorSelect[] = {1, 1, 1, 1};
            colorSelect2[] = {1, 1, 1, 1};
            onLBSelChanged = "_this call skw_ui_fnc_onStationSelected";
        };
        // Switches between the station list and the last tracks of this radio.
        // Switches between the station list and the last tracks of this radio.
        ICON_BUTTON(HistoryToggle,1714,1754,1764,"call skw_ui_fnc_onHistory","$STR_skw_ui_historyTooltip");
        class HistoryList: RscListNBox {
            idc = 1105;
            PLACEHOLDER;
            columns[] = {0};
            drawSideArrows = 0;
            idcLeft = -1;
            idcRight = -1;
            colorBackground[] = COLOR_FIELD;
            colorSelectBackground[] = COLOR_SELECT;
            colorSelectBackground2[] = COLOR_SELECT;
            onLBSelChanged = "_this call skw_ui_fnc_onHistorySelected";
        };
        // Star next to the station name: adds the station to the favourites.
        class Favourite: skw_ui_clickable {
            idc = 1207;
            PLACEHOLDER;
            onButtonClick = "call skw_ui_fnc_onFavourite";
        };
        class UrlLabel: RscText {
            idc = 1502;
            PLACEHOLDER;
            text = "$STR_skw_ui_customUrl";
            colorText[] = COLOR_MUTED;
        };
        class Url: RscEdit {
            idc = 1500;
            PLACEHOLDER;
            onKeyUp = "(_this select 0) call skw_ui_fnc_fieldTooltip";
        };
        ICON_BUTTON(UrlPlay,1501,1541,1551,"call skw_ui_fnc_onPlayUrl","");
        ICON_BUTTON(Manage,1507,1547,1557,"'personal' call skw_ui_fnc_managerShow","");
        // Invisible handles on the right and bottom edge: drag to make the window wider or taller.
        class EdgeRight: skw_ui_clickable {
            idc = 1622;
            PLACEHOLDER;
        };
        class EdgeBottom: skw_ui_clickable {
            idc = 1623;
            PLACEHOLDER;
        };
        // Invisible handle over the grip: drag to make the window wider and taller at once.
        class Grip: skw_ui_clickable {
            idc = 1620;
            PLACEHOLDER;
            tooltip = "$STR_skw_ui_resizeHint";
        };
        // Over the top left corner, e.g. the Christmas hat (design decoration).
        class Decoration: RscPicture {
            idc = 1009;
            PLACEHOLDER;
            text = "";
        };
    };
};
