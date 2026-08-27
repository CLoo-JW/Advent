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

            implicitSize: 18

            source: 
                Audio.outputHigh
                ? mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/volumeHighIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/volumeHighIcon.svg")
                : Audio.outputMuted
                    ? mouseArea.containsMouse
                        ? "file://" + Quickshell.shellPath("assets/volumeMutedIconHover.svg")
                        : "file://" + Quickshell.shellPath("assets/volumeMutedIcon.svg")
                    : mouseArea.containsMouse
                        ? "file://" + Quickshell.shellPath("assets/volumeLowIconHover.svg")
                        : "file://" + Quickshell.shellPath("assets/volumeLowIcon.svg")
        }

        Rectangle {
            width: 1.8
            height: 9

            radius: 50

            color: Colours.tertiary
        }

        Text {

            text: Audio.outputPercent + "%"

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
