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

    implicitHeight: innerWorkspaceBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerWorkspaceBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        0.60
    )

    RectangularShadow {
        anchors.fill: innerWorkspaceBox

        radius: innerWorkspaceBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerWorkspaceBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.controlInnerWidth

        radius: Theme.containerRadius

        color: Qt.rgba(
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
                rightMargin: 0
            }

            spacing: 1

            Microphone {}
            Volume {}
            
        }
    }
}
