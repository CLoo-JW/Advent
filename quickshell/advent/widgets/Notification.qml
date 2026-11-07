// Date edited: 29/08/2026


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
    implicitWidth: Theme.notificationInnerWidth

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

    anchors.horizontalCenterOffset: -0.5

    RowLayout {
        anchors {
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }

        spacing: Theme.notificationSpacing

        Item {
            implicitWidth: Theme.notificationIconSize
            implicitHeight: Theme.notificationIconSize

            // Normal icon
            IconImage {
                implicitSize: Theme.notificationIconSize

                source: 
                    Alerts.muteNotifications
                    ? "file://" + Quickshell.shellPath("assets/notificationMutedIcon.svg")
                    : Alerts.hasNotifications
                        ? "file://" + Quickshell.shellPath("assets/notificationActiveIcon.svg")
                        : "file://" + Quickshell.shellPath("assets/notificationIcon.svg")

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
                implicitSize: Theme.notificationIconSize

                source: 
                    Alerts.muteNotifications
                    ? "file://" + Quickshell.shellPath("assets/notificationMutedIconHover.svg")
                    : Alerts.hasNotifications
                        ?"file://" + Quickshell.shellPath("assets/notificationActiveIconHover.svg")
                        : "file://" + Quickshell.shellPath("assets/notificationIconHover.svg")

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
            Layout.preferredWidth: Theme.notificationTextWidth

            text: 
                Alerts.muteNotifications
                ? ""
                : Alerts.hasNotifications
                    ? Alerts.count > 9
                        ? "9+"
                        : Alerts.count
                    : ""

            color: Colours.text

            font.family: Theme.fontFamily
            font.pixelSize: Theme.fontSizeNormal
            font.weight: Font.Bold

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
                Alerts.toggleNotifications();
            }
        }
    }
}
