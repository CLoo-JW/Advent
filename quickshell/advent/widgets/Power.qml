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
        Theme.outerContainerOpacity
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
                Theme.innerContainerOpacity
            )

        Behavior on color {
            ColorAnimation {
                duration: Theme.containerHighlightDuration
                easing.type: Easing.OutSine
            }
        }

        anchors.horizontalCenterOffset: -0.5

        Rectangle {
            anchors.centerIn: parent

            // Size & Shape
            implicitHeight: Theme.buttonSize
            implicitWidth: Theme.buttonSize
            radius: Theme.buttonRadius

            color: "transparent"

            Item {
                anchors.centerIn: parent

                implicitWidth: Theme.powerButtonIconSize
                implicitHeight: Theme.powerButtonIconSize

                // Normal icon
                IconImage {
                    anchors.centerIn: parent

                    implicitSize: Theme.powerButtonIconSize

                    source: "file://" + Quickshell.shellPath("assets/powerIcon.svg")

                    opacity:
                        mouseArea.containsMouse
                        ? 0.0
                        : 1.0

                    Behavior on opacity {
                        NumberAnimation {
                            duration: Theme.iconSwitchDuration
                            easing.type: Easing.OutSine
                        }
                    }
                }

                // Hover icon
                IconImage {
                    anchors.centerIn: parent

                    implicitSize: Theme.powerButtonIconSize

                    source: "file://" + Quickshell.shellPath("assets/powerIconHover.svg")

                    opacity:
                        mouseArea.containsMouse
                        ? 1.0
                        : 0.0

                    Behavior on opacity {
                        NumberAnimation {
                            duration: Theme.iconSwitchDuration
                            easing.type: Easing.OutSine
                        }
                    }
                }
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
