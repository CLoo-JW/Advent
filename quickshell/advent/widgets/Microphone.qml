// Date edited: 28/08/2026


import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick.Effects

import qs.theme
import qs.services

Rectangle {
    id: root

    implicitHeight: Theme.innerHeight
    implicitWidth: 69

    radius: Theme.containerRadius

    color:
        mouseArea.containsMouse
        ? Colours.surfaceVariant
        : Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            1
        )

    anchors.horizontalCenterOffset: -0.5

    RowLayout {
        anchors {
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }

        spacing: 3

        IconImage {

            implicitSize: 16

            source: 
                Audio.inputMuted
                ? mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/microphoneMutedIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/microphoneMutedIcon.svg")
                : mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/microphoneIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/microphoneIcon.svg")
        }

        Rectangle {
            width: 1.8
            height: 9

            radius: 50

            color: Colours.tertiary
        }

        Text {

            text: Audio.inputPercent + "%"

            color: Colours.text

            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeSmall
            font.weight: Font.Medium

            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter

        }
    }

    // Mouse interaction
    MouseArea {
        id: mouseArea

        hoverEnabled: true

        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor
    }
}
