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

    implicitHeight: innerClockBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerClockBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        0.60
    )

    RectangularShadow {
        anchors.fill: innerClockBox

        radius: innerClockBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerClockBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.clockInnerWidth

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

            spacing: 6

            IconImage {

                implicitSize: 21

                source: 
                    mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/calendarIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/calendarIcon.svg")
            }

            Rectangle {
                width: 1.8
                height: 14

                radius: 50

                color: Colours.tertiary
            }

            Text {

                text: Time.time

                color: Colours.text

                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeNormal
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
}
