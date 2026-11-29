// Date edited: 31/08/2026


import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Shapes

import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

import qs.theme
import qs.services

Rectangle {
    id: root

    implicitHeight: Theme.innerHeight
    implicitWidth: Theme.gpuInnerWidth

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
            horizontalCenterOffset: -1
        }

        spacing: Theme.gpuIconSpacing

        Item {
            implicitWidth: Theme.gpuIconSize
            implicitHeight: Theme.gpuIconSize

            // Normal icon
            IconImage {
                anchors {
                    centerIn: parent
                    verticalCenterOffset: 1
                }

                implicitSize: Theme.gpuIconSize

                source: "file://" + Quickshell.shellPath("assets/gpuIcon.svg")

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
                anchors {
                    centerIn: parent
                    verticalCenterOffset: 1
                }
                
                implicitSize: Theme.gpuIconSize

                source: "file://" + Quickshell.shellPath("assets/gpuIconHover.svg")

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

        RowLayout {
            spacing: Theme.gpuProgressSpacing

            Item {
                id: gpuUsage

                property int value: Resources.gpuUsage

                property int lineWidth: Theme.gpuProgressWidth

                implicitWidth: Theme.gpuProgressSize
                implicitHeight: Theme.gpuProgressSize

                readonly property int maxValue: Theme.gpuUsageMaxValue

                property int gapDegrees: 
                    value == maxValue || value == 0
                    ? 0
                    : 25

                property color progressStartColour: Colours.primary
                property color progressMiddleColour: Colours.primary
                property color progressEndColour: Colours.secondary

                property color remainingColour: Colours.textMuted

                readonly property color progressColour: {
                    const v = Math.max(0, Math.min(maxValue, value));

                    if (v <= (maxValue / 2)) {
                        return mixColor(progressStartColour, progressMiddleColour, v / (maxValue / 2));
                    }

                    return mixColor(progressMiddleColour, progressEndColour, (v - (maxValue / 2)) / (maxValue / 2));
                }


                function mixColor(startColor, endColor, amount) {
                    amount = Math.max(0, Math.min(1, amount));

                    return Qt.rgba(
                        startColor.r + (endColor.r - startColor.r) * amount,
                        startColor.g + (endColor.g - startColor.g) * amount,
                        startColor.b + (endColor.b - startColor.b) * amount,
                        startColor.a + (endColor.a - startColor.a) * amount
                    );
                }


                Behavior on value {
                    NumberAnimation {
                        duration: Theme.gpuProgressDuration
                        easing.type: Easing.OutSine
                    }
                }

                Shape {
                    id: usage

                    anchors.fill: parent

                    preferredRendererType: Shape.CurveRenderer

                    readonly property real radius: (Math.min(width, height) / 2) - (gpuUsage.lineWidth / 2)
                    readonly property real gap: gpuUsage.gapDegrees
                    readonly property real fullSweep: 360 - (gap * 2)
                    readonly property real clamped: Math.max(0, Math.min(gpuUsage.maxValue, gpuUsage.value))
                    readonly property real progressSweep: (clamped / gpuUsage.maxValue) * fullSweep
                    readonly property real startDeg: -90 + (gap / 2)

                    // Remaining grey part
                    ShapePath {
                        strokeColor: usage.clamped < gpuUsage.maxValue
                                        ? gpuUsage.remainingColour
                                        : "transparent"
                        strokeWidth: gpuUsage.lineWidth
                        
                        fillColor: "transparent"

                        capStyle: ShapePath.RoundCap

                        PathAngleArc {
                            centerX: usage.width / 2
                            centerY: usage.height / 2

                            radiusX: usage.radius
                            radiusY: usage.radius

                            startAngle: usage.startDeg + usage.progressSweep + usage.gap
                            sweepAngle: usage.fullSweep - usage.progressSweep
                        }
                    }

                    // Coloured progress part
                    ShapePath {
                        strokeColor: usage.clamped > 0
                                        ? gpuUsage.progressColour
                                        : "transparent"
                        strokeWidth: gpuUsage.lineWidth

                        fillColor: "transparent"

                        capStyle: ShapePath.RoundCap

                        PathAngleArc {
                            centerX: usage.width / 2
                            centerY: usage.height / 2

                            radiusX: usage.radius
                            radiusY: usage.radius

                            startAngle: usage.startDeg
                            sweepAngle: usage.progressSweep
                        }
                    }
                }

                Text {
                    anchors.centerIn: parent

                    text: gpuUsage.value + "%"

                    color: Colours.text

                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeSmall - 1
                    font.weight: Font.Medium

                    style: Text.Outline
                    styleColor: "#000000"
                }
            }

            Item {
                implicitWidth: separator.width
                implicitHeight: separator.height

                Rectangle {
                    id: separator

                    width: 1.8
                    height: 14

                    radius: 50

                    color: Colours.tertiary
                }
            }

            Item {
                id: gpuTemperature

                property int value: Resources.gpuTemp

                property int lineWidth: Theme.gpuProgressWidth

                implicitWidth: Theme.gpuProgressSize
                implicitHeight: Theme.gpuProgressSize

                readonly property int maxValue: Theme.gpuTempMaxValue

                property int gapDegrees: 
                    value == maxValue || value == 0
                    ? 0
                    : 25

                property color progressStartColour: Colours.primary
                property color progressMiddleColour: Colours.primary
                property color progressEndColour: Colours.secondary

                property color remainingColour: Colours.textMuted

                readonly property color progressColour: {
                    const v = Math.max(0, Math.min(maxValue, value));

                    if (v <= (maxValue / 2)) {
                        return mixColor(progressStartColour, progressMiddleColour, v / (maxValue / 2));
                    }

                    return mixColor(progressMiddleColour, progressEndColour, (v - (maxValue / 2)) / (maxValue / 2));
                }


                function mixColor(startColor, endColor, amount) {
                    amount = Math.max(0, Math.min(1, amount));

                    return Qt.rgba(
                        startColor.r + (endColor.r - startColor.r) * amount,
                        startColor.g + (endColor.g - startColor.g) * amount,
                        startColor.b + (endColor.b - startColor.b) * amount,
                        startColor.a + (endColor.a - startColor.a) * amount
                    );
                }


                Behavior on value {
                    NumberAnimation {
                        duration: Theme.gpuProgressDuration
                        easing.type: Easing.OutSine
                    }
                }

                Shape {
                    id: temperature

                    anchors.fill: parent

                    preferredRendererType: Shape.CurveRenderer

                    readonly property real radius: (Math.min(width, height) / 2) - (gpuTemperature.lineWidth / 2)
                    readonly property real gap: gpuTemperature.gapDegrees
                    readonly property real fullSweep: 360 - (gap * 2)
                    readonly property real clamped: Math.max(0, Math.min(gpuTemperature.maxValue, gpuTemperature.value))
                    readonly property real progressSweep: (clamped / gpuTemperature.maxValue) * fullSweep
                    readonly property real startDeg: -90 + (gap / 2)

                    // Remaining grey part
                    ShapePath {
                        strokeColor: temperature.clamped < gpuTemperature.maxValue
                                        ? gpuTemperature.remainingColour
                                        : "transparent"
                        strokeWidth: gpuTemperature.lineWidth
                        
                        fillColor: "transparent"

                        capStyle: ShapePath.RoundCap

                        PathAngleArc {
                            centerX: temperature.width / 2
                            centerY: temperature.height / 2

                            radiusX: temperature.radius
                            radiusY: temperature.radius

                            startAngle: temperature.startDeg + temperature.progressSweep + temperature.gap
                            sweepAngle: temperature.fullSweep - temperature.progressSweep
                        }
                    }

                    // Coloured progress part
                    ShapePath {
                        strokeColor: temperature.clamped > 0
                                        ? gpuTemperature.progressColour
                                        : "transparent"
                        strokeWidth: gpuTemperature.lineWidth

                        fillColor: "transparent"

                        capStyle: ShapePath.RoundCap

                        PathAngleArc {
                            centerX: temperature.width / 2
                            centerY: temperature.height / 2

                            radiusX: temperature.radius
                            radiusY: temperature.radius

                            startAngle: temperature.startDeg
                            sweepAngle: temperature.progressSweep
                        }
                    }
                }

                Text {
                    anchors {
                        centerIn: parent
                        verticalCenterOffset: 0.5
                    }

                    text: gpuTemperature.value + "°C"

                    color: Colours.text

                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeSmall - 1
                    font.weight: Font.Medium

                    style: Text.Outline
                    styleColor: "#000000"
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
