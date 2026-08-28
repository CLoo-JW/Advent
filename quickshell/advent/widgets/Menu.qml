// Date edited: 28/08/2026


import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick.Effects

import qs.theme

Rectangle {
    id: root

    implicitHeight: innerMenuBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerMenuBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerMenuBox

        radius: innerMenuBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerMenuBox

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

                implicitWidth: Theme.menuButtonIconSize
                implicitHeight: Theme.menuButtonIconSize

                // Normal icon
                IconImage {
                    anchors.centerIn: parent

                    implicitSize: Theme.menuButtonIconSize

                    source: "file://" + Quickshell.shellPath("assets/menuIcon.svg")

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

                    implicitSize: Theme.menuButtonIconSize

                    source: "file://" + Quickshell.shellPath("assets/menuIconHover.svg")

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
