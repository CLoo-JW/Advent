// Date edited: 29/08/2026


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
    implicitWidth: Theme.networkInnerWidth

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
            horizontalCenterOffset: 1
        }

        spacing: Theme.networkSpacing

        Item {
            implicitWidth: Theme.networkIconSize
            implicitHeight: Theme.networkIconSize

            // Normal icon
            IconImage {
                implicitSize: Theme.networkIconSize

                source: 
                    Network.hasInternet
                    ? Network.connectionType == "ethernet"
                        ? "file://" + Quickshell.shellPath("assets/ethernetIcon.svg")
                        : Network.connectionType == "wifi"
                            ? "file://" + Quickshell.shellPath("assets/wifiIcon.svg")
                            : "file://" + Quickshell.shellPath("assets/noInternetIcon.svg")
                    : "file://" + Quickshell.shellPath("assets/noInternetIcon.svg")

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
                implicitSize: Theme.networkIconSize

                source: 
                    Network.hasInternet
                    ? Network.connectionType == "ethernet"
                        ? "file://" + Quickshell.shellPath("assets/ethernetIconHover.svg")
                        : Network.connectionType == "wifi"
                            ? "file://" + Quickshell.shellPath("assets/wifiIconHover.svg")
                            : "file://" + Quickshell.shellPath("assets/noInternetIconHover.svg")
                    : "file://" + Quickshell.shellPath("assets/noInternetIconHover.svg")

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
            Layout.preferredWidth: Theme.networkTextWidth
            
            text: Network.networkName

            elide: Text.ElideRight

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
