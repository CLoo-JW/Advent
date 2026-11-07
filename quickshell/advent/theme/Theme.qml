// Date edited: 01/09/2026


pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Services.SystemTray

import qs.services

Singleton {

    // Font
    readonly property string fontFamily: "Inter"
    readonly property int fontSizeSmall: 12
    readonly property int fontSizeNormal: 14
    readonly property int fontSizeLarge: 18

    // Bar
    readonly property int barHeight: 43
    readonly property int horizontalPadding: 14
    readonly property int widgetSpacing: 8

    // Container
    readonly property int backgroundContainerHeight: 8
    readonly property int backgroundContainerWidth: 10
    readonly property int containerRadius: 50
    readonly property int innerHeight: 30
    readonly property double innerContainerOpacity: 0.90
    readonly property double outerContainerOpacity: 0.6
    readonly property int containerHighlightDuration: 120
    readonly property int iconSwitchDuration: 120
    
    // Workspaces
    readonly property int workspaceInnerWidth: (workspaceWidth * 5) + (workspaceSpacing * 4) + 16
    readonly property int workspaceSpacing: 8
    readonly property int workspaceWidth: 28
    readonly property int workspaceHeight: 28
    readonly property int workspaceRadius: 50
    readonly property int workspaceActiveIconSize: 24
    readonly property int workspaceInactiveIconSize: 18
    readonly property double workspaceUnoccupiedOpacity: 0.2

    // Power/Menu Button
    readonly property int powerButtonIconSize: 24
    readonly property int menuButtonIconSize: 20
    readonly property int buttonSize: 30
    readonly property int buttonRadius: 50

    // Clock
    readonly property int clockInnerWidth: clickIconSize + clockSpacing + clockTextWidth + 24
    readonly property int clickIconSize: 22
    readonly property int clockSpacing: 12
    readonly property int timeSpacing: 8
    readonly property int clockTextWidth: clockFontMetrics.advanceWidth(Time.date) + clockTimeWidth + timeSpacing
    readonly property int clockTimeWidth: clockFontMetrics.advanceWidth("00:00 AM")
    FontMetrics {
        id: clockFontMetrics

        font.family: fontFamily
        font.pixelSize: fontSizeNormal
        font.weight: Font.Medium
    }

    // Control
    readonly property int controlInnerWidth: volumeInnerWidth + microphoneInnerWidth + networkInnerWidth + notificationInnerWidth

    // Volume
    readonly property int volumeInnerWidth: 74
    readonly property int volumeIconSize: 18
    readonly property int volumeSpacing: 5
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
        ? 74
        : 38
    readonly property int microphoneIconSize: 18
    readonly property int microphoneTextWidth: microphoneFontMetrics.advanceWidth("100%")
    FontMetrics {
        id: microphoneFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeSmall
        font.weight: Font.Medium
    }

    // Network
    readonly property int networkInnerWidth: networkTextWidth + networkIconSize + networkSpacing + 18
    readonly property int networkIconSize: 18
    readonly property int networkSpacing: 2
    readonly property int networkTextWidth: 
        (wifiFontMetrics.advanceWidth(Network.networkName) + 5) > (wifiFontMetrics.advanceWidth("Disconnected") + 5)
        ? (wifiFontMetrics.advanceWidth("Disconnected") + 5)
        : (wifiFontMetrics.advanceWidth(Network.networkName) + 5)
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
            ? 56
            : 48
        : 40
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

    // Tray
    readonly property int trayInnerWidth: (SystemTray.items.values.length * trayItemWidth)
    readonly property int traySpacing: 0
    readonly property int trayGlowDuration: 120
    readonly property int trayItemWidth: 40
    readonly property int trayItemSize: 20

    // Statistics
    readonly property int statisticsInnerWidth: cpuInnerWidth + gpuInnerWidth + ramInnerWidth + (statisticsSpacing * 3)
    readonly property int statisticsSpacing: 0

    // CPU
    readonly property int cpuInnerWidth: cpuIconSize + (cpuProgressWidth * 4) + (cpuProgressSize * 2) + cpuIconSpacing + (cpuProgressSpacing * 2) + 14
    readonly property int cpuIconSize: 22
    readonly property int cpuProgressWidth: 3
    readonly property int cpuProgressSize: 24
    readonly property int cpuUsageMaxValue: 100
    readonly property int cpuTempMaxValue: 100
    readonly property int cpuProgressDuration: 300
    readonly property int cpuIconSpacing: 6
    readonly property int cpuProgressSpacing: 8

    // GPU
    readonly property int gpuInnerWidth: gpuIconSize + (gpuProgressWidth * 4) + (gpuProgressSize * 2) + gpuIconSpacing + (gpuProgressSpacing * 2) + 14
    readonly property int gpuIconSize: 34
    readonly property int gpuProgressWidth: 3
    readonly property int gpuProgressSize: 24
    readonly property int gpuUsageMaxValue: 100
    readonly property int gpuTempMaxValue: 100
    readonly property int gpuProgressDuration: 300
    readonly property int gpuIconSpacing: 4
    readonly property int gpuProgressSpacing: 8

    // RAM
    readonly property int ramInnerWidth: ramIconSize + (ramProgressWidth * 2) + ramProgressSize + ramIconSpacing + (ramProgressSpacing * 2) + ramTextWidth + 10
    readonly property int ramIconSize: 24
    readonly property int ramProgressWidth: 3
    readonly property int ramProgressSize: 24
    readonly property int ramUsageMaxValue: 100
    readonly property int ramProgressDuration: 300
    readonly property int ramIconSpacing: 7
    readonly property int ramProgressSpacing: 8
    readonly property int ramTextWidth: ramFontMetrics.advanceWidth("99.9 GB")
    FontMetrics {
        id: ramFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeNormal
        font.weight: Font.Medium
    }

    // Player
    readonly property int playerTextWidth: playerFontMetrics.advanceWidth(Media.artist != "" 
                                                                            ? Media.title + " - " + Media.artist 
                                                                            : Media.title)
    FontMetrics {
        id: playerFontMetrics

        font.family: Theme.fontFamily
        font.pixelSize: Theme.fontSizeNormal
        font.weight: Font.Medium
    }
}
