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

    implicitHeight: innerControlBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerControlBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerControlBox

        radius: innerControlBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerControlBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.controlInnerWidth

        radius: Theme.containerRadius

        color: Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            Theme.innerContainerOpacity
        )

        RowLayout {
            anchors {
                horizontalCenter: parent.horizontalCenter
                verticalCenter: parent.verticalCenter
                rightMargin: 0
            }

            spacing: 0

            Notification {}

            Wifi {}

            Microphone {
                visible: Audio.inputAvailable
            }

            Volume {}
            
        }
    }
}
