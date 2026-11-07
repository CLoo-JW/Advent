// Date edited: 31/08/2026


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

    implicitHeight: innerStatisticsBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerStatisticsBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerStatisticsBox

        radius: innerStatisticsBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerStatisticsBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.statisticsInnerWidth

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

            spacing: Theme.statisticsSpacing

            CPU {

            }

            GPU {

            }

            RAM {

            }
        }
    }
}
