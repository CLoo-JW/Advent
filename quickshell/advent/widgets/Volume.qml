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
    implicitWidth: Theme.volumeInnerWidth

    radius: Theme.containerRadius

    color:
        mouseArea.containsMouse
        ? Colours.surfaceVariant
        : "transparent"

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

        spacing: Theme.volumeSpacing

        Item {
            implicitWidth: Theme.volumeIconSize
            implicitHeight: Theme.volumeIconSize

            // Normal icons
            IconImage {
                implicitSize: Theme.volumeIconSize

                source: 
                    Audio.outputMuted
                    ? Audio.outputHigh
                        ? "file://" + Quickshell.shellPath("assets/volumeHighMutedIcon.svg")
                        : Audio.outputZero
                            ? "file://" + Quickshell.shellPath("assets/volumeZeroIcon.svg")
                            : "file://" + Quickshell.shellPath("assets/volumeLowMutedIcon.svg")
                    : Audio.outputHigh
                        ? "file://" + Quickshell.shellPath("assets/volumeHighIcon.svg")
                        : Audio.outputZero
                            ? "file://" + Quickshell.shellPath("assets/volumeZeroIcon.svg")
                            : "file://" + Quickshell.shellPath("assets/volumeLowIcon.svg")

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

            // Hover icons
            IconImage {
                implicitSize: Theme.volumeIconSize

                source: 
                    Audio.outputMuted
                    ? Audio.outputHigh
                        ? "file://" + Quickshell.shellPath("assets/volumeHighMutedIconHover.svg")
                        : Audio.outputZero
                            ? "file://" + Quickshell.shellPath("assets/volumeZeroIconHover.svg")
                            : "file://" + Quickshell.shellPath("assets/volumeLowMutedIconHover.svg")
                    : Audio.outputHigh
                        ? "file://" + Quickshell.shellPath("assets/volumeHighIconHover.svg")
                        : Audio.outputZero
                            ? "file://" + Quickshell.shellPath("assets/volumeZeroIconHover.svg")
                            : "file://" + Quickshell.shellPath("assets/volumeLowIconHover.svg")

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

        // Rectangle {
        //     width: 1.8
        //     height: 11

        //     radius: 50

        //     color: Colours.tertiary
        // }

        Text {
            Layout.preferredWidth: Theme.volumeTextWidth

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

        acceptedButtons:
            Qt.LeftButton | 
            Qt.RightButton

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                // Control center opens
            }
            else if (mouse.button === Qt.RightButton) {
                Audio.toggleOutputMute();
            }
        }

        onWheel: wheel => {
            if (wheel.angleDelta.y > 0) {
                Audio.increaseOutput();
            }
            else if (wheel.angleDelta.y < 0) {
                Audio.decreaseOutput();
            }
                
            wheel.accepted = true;
        }
    }
}
