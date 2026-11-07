// Date edited: 28/08/2026


import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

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
        Theme.outerContainerOpacity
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
                Theme.innerContainerOpacity
            )

        Behavior on color {
            ColorAnimation {
                duration: Theme.containerHighlightDuration
                easing.type: Easing.OutSine
            }
        }

        RowLayout {
            anchors {
                horizontalCenter: parent.horizontalCenter
                verticalCenter: parent.verticalCenter
            }

            spacing: Theme.clockSpacing

            Item {
                implicitWidth: Theme.clickIconSize
                implicitHeight: Theme.clickIconSize

                // Normal icon
                IconImage {
                    implicitSize: Theme.clickIconSize

                    source: "file://" + Quickshell.shellPath("assets/calendarIcon.svg")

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
                    implicitSize: Theme.clickIconSize

                    source: "file://" + Quickshell.shellPath("assets/calendarIconHover.svg")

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

            Item {
                implicitWidth: Theme.clockTextWidth
                implicitHeight: Theme.clickIconSize

                RowLayout {
                    anchors {
                        horizontalCenter: parent.horizontalCenter
                        verticalCenter: parent.verticalCenter
                    }

                    spacing: Theme.timeSpacing

                    Text {
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        text: Time.date

                        color: Colours.text

                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeNormal
                        font.weight: Font.Medium

                        verticalAlignment: Text.AlignVCenter
                        horizontalAlignment: Text.AlignLeft
                    }

                    Item {
                        implicitWidth: separator.width
                        implicitHeight: separator.height

                        Layout.rightMargin: -Theme.timeSpacing

                        Rectangle {
                            id: separator

                            width: 1.8
                            height: 14

                            radius: 50

                            color: Colours.tertiary
                        }
                    }

                    Item {
                        implicitWidth: Theme.clockTimeWidth
                        implicitHeight: Theme.clickIconSize

                        Text {
                            Layout.preferredWidth: Theme.clockTimeWidth

                            anchors.fill: parent

                            text: Time.time

                            color: Colours.text

                            font.family: Theme.fontFamily
                            font.pixelSize: Theme.fontSizeNormal
                            font.weight: Font.Medium

                            verticalAlignment: Text.AlignVCenter
                            horizontalAlignment: Text.AlignHCenter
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
