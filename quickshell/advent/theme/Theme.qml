// Date edited: 27/08/2026


pragma Singleton

import Quickshell

Singleton {

    // Font
    readonly property string fontFamily: "Inter"
    readonly property int fontSizeSmall: 11
    readonly property int fontSizeNormal: 13
    readonly property int fontSizeLarge: 18

    // Bar
    readonly property int barHeight: 43
    readonly property int horizontalPadding: 14
    readonly property int widgetSpacing: 8
    readonly property int backgroundContainerHeight: 8
    readonly property int backgroundContainerWidth: 9
    readonly property int containerRadius: 50
    readonly property int innerHeight: 30

    // Workspaces
    readonly property int workspaceSpacing: 9
    readonly property int workspaceWidth: 28
    readonly property int workspaceHeight: 28
    readonly property int workspaceRadius: 50
    readonly property int workspaceActiveIconSize: 23
    readonly property int workspaceInactiveIconSize: 18
    readonly property double workspaceUnoccupiedOpacity: 0.2
    readonly property int workspaceInnerWidth: 200

    // Power/Search Button
    readonly property int powerButtonIconSize: 24
    readonly property int searchButtonIconSize: 18
    readonly property int buttonSize: 30
    readonly property int buttonRadius: 50

    // Clock
    readonly property int clockInnerWidth: 235

    // Control
    readonly property int controlInnerWidth: 235

    // Volume


}