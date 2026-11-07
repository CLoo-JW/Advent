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

    implicitHeight: Theme.innerHeight
    implicitWidth: Theme.microphoneInnerWidth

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

        spacing: 5

        Item {
            implicitWidth: Theme.microphoneIconSize
            implicitHeight: Theme.microphoneIconSize

            // Normal icons
            IconImage {
                implicitSize: Theme.microphoneIconSize

                source: 
                    Audio.inputMuted || Audio.inputZero
                    ? "file://" + Quickshell.shellPath("assets/microphoneMutedIcon.svg")
                    : "file://" + Quickshell.shellPath("assets/microphoneIcon.svg")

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
                implicitSize: Theme.microphoneIconSize

                source: 
                    Audio.inputMuted || Audio.inputZero
                    ? "file://" + Quickshell.shellPath("assets/microphoneMutedIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/microphoneIconHover.svg")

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

        Text {
            visible: Audio.inputAvailable

            Layout.preferredWidth: Theme.microphoneTextWidth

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

        acceptedButtons:
            Qt.LeftButton | 
            Qt.RightButton

        onClicked: mouse => {
            if (mouse.button === Qt.LeftButton) {
                // Control center opens
            }
            else if (mouse.button === Qt.RightButton) {
                Audio.toggleInputMute();
            }
        }

        onWheel: wheel => {
            if (wheel.angleDelta.y > 0) {
                Audio.increaseInput();
            }
            else if (wheel.angleDelta.y < 0) {
                Audio.decreaseInput();
            }
                
            wheel.accepted = true;
        }
    }
}
