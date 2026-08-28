// Date edited: 29/08/2026


pragma Singleton

import QtQuick
import Quickshell

import qs.services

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

    // Container
    readonly property int backgroundContainerHeight: 8
    readonly property int backgroundContainerWidth: 9
    readonly property int containerRadius: 50
    readonly property int innerHeight: 30
    readonly property double innerContainerOpacity: 0.85
    readonly property double outerContainerOpacity: 0.6
    readonly property int containerHighlightDuration: 120
    readonly property int iconSwitchDuration: 120
    
    // Workspaces
    readonly property int workspaceSpacing: 9
    readonly property int workspaceWidth: 28
    readonly property int workspaceHeight: 28
    readonly property int workspaceRadius: 50
    readonly property int workspaceActiveIconSize: 23
    readonly property int workspaceInactiveIconSize: 18
    readonly property double workspaceUnoccupiedOpacity: 0.2
    readonly property int workspaceInnerWidth: 200

    // Power/Menu Button
    readonly property int powerButtonIconSize: 24
    readonly property int menuButtonIconSize: 20
    readonly property int buttonSize: 30
    readonly property int buttonRadius: 50

    // Clock
    readonly property int clockInnerWidth: clickIconSize + (clockSpacing * 2) + clockTextWidth + 24
    readonly property int clickIconSize: 21
    readonly property int clockSpacing: 6
    readonly property int clockTextWidth: clockFontMetrics.advanceWidth(Time.time)
    FontMetrics {
        id: clockFontMetrics

        font.family: fontFamily
        font.pixelSize: fontSizeNormal
        font.weight: Font.Medium
    }

    // Control
    readonly property int controlInnerWidth: volumeInnerWidth + microphoneInnerWidth + networkInnerWidth + notificationInnerWidth

    // Volume
    readonly property int volumeInnerWidth: 75
    readonly property int volumeIconSize: 18
    readonly property int volumeTextWidth: volumeFontMetrics.advanceWidth("100%")
    FontMetrics {
        id: volumeFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeSmall
        font.weight: Font.Medium
    }

    // Microphone
    readonly property int microphoneInnerWidth: 
        Audio.inputAvailable 
        ? 75
        : 0
    readonly property int microphoneIconSize: 18
    readonly property int microphoneTextWidth: microphoneFontMetrics.advanceWidth("100%")
    FontMetrics {
        id: microphoneFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeSmall
        font.weight: Font.Medium
    }

    // Network
    readonly property int networkInnerWidth: 75
    readonly property int networkIconSize: 18
    readonly property int networkTextWidth: microphoneFontMetrics.advanceWidth("00000")
    FontMetrics {
        id: wifiFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeSmall
        font.weight: Font.Medium
    }

    // Notification
    readonly property int notificationInnerWidth: 
        Alerts.hasNotifications && !Alerts.muteNotifications
        ? Alerts.count > 9
            ? 57
            : 50
        : 43
    readonly property int notificationIconSize: 20
    readonly property int notificationSpacing: 2
    readonly property int notificationTextWidth: 
       Alerts.hasNotifications && !Alerts.muteNotifications
        ? Alerts.count > 9
            ? notificationFontMetrics.advanceWidth("9+")
            : notificationFontMetrics.advanceWidth("9")
        : 0
    FontMetrics {
        id: notificationFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeNormal
        font.weight: Font.Bold
    }
}
