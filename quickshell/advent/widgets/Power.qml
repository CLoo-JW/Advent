// Date edited: 27/08/2026


import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick.Effects

import qs.theme

Rectangle {
    id: root

    implicitHeight: innerPowerBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerPowerBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        0.60
    )

    RectangularShadow {
        anchors.fill: innerPowerBox

        radius: innerPowerBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerPowerBox

        anchors.centerIn: parent

        implicitHeight: Theme.buttonSize
        implicitWidth: Theme.buttonSize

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

        Rectangle {
            anchors.centerIn: parent

            // Size & Shape
            implicitHeight: Theme.buttonSize
            implicitWidth: Theme.buttonSize
            radius: Theme.buttonRadius

            color: "transparent"

            // set workspace icon
            IconImage {
                anchors.centerIn: parent

                implicitSize: Theme.powerButtonIconSize

                source: 
                    mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/powerIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/powerIcon.svg")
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
}
