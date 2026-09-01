// Date edited: 01/09/2026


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
    implicitWidth: Theme.cpuInnerWidth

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

        spacing: Theme.cpuIconSpacing

        Item {
            implicitWidth: Theme.cpuIconSize
            implicitHeight: Theme.cpuIconSize

            // Normal icon
            IconImage {
                implicitSize: Theme.cpuIconSize

                source: "file://" + Quickshell.shellPath("assets/cpuIcon.svg")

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
                implicitSize: Theme.cpuIconSize

                source: "file://" + Quickshell.shellPath("assets/cpuIconHover.svg")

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
            spacing: Theme.cpuProgressSpacing

            Item {
                id: cpuUsage

                property int value: Resources.cpuUsage

                property int lineWidth: Theme.cpuProgressWidth

                implicitWidth: Theme.cpuProgressSize
                implicitHeight: Theme.cpuProgressSize

                readonly property int maxValue: Theme.cpuUsageMaxValue


                property int gapDegrees: 
                    value == maxValue || value == 0
                    ? 0
                    : 25
    
                property color progressStartColour: "#FF85FF"
                property color progressMiddleColour: "#FF85FF"
                property color progressEndColour: "#E74575"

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
                        duration: Theme.cpuProgressDuration
                        easing.type: Easing.OutSine
                    }
                }

                Canvas {
                    id: usage

                    anchors.fill: parent

                    onPaint: {
                        const ctx = getContext("2d");

                        ctx.clearRect(0, 0, width, height);

                        const cx = width / 2;

                        const cy = height / 2;

                        const radius = Math.min(width, height) / 2 - cpuUsage.lineWidth / 2;

                        const fullCircle = Math.PI * 2;

                        const startAngle = -Math.PI / 2;

                        const clampedValue = Math.max(0, Math.min(cpuUsage.maxValue, cpuUsage.value));

                        const gapAngle = cpuUsage.gapDegrees * Math.PI / 180;

                        // There are TWO gaps
                        const drawableCircle = fullCircle - (gapAngle * 2);

                        // Percentage of the drawable part
                        const progressSweep = (clampedValue / cpuUsage.maxValue) * drawableCircle;

                        const remainingSweep = ((cpuUsage.maxValue - clampedValue) / cpuUsage.maxValue) * drawableCircle;

                        ctx.lineWidth = cpuUsage.lineWidth;

                        ctx.lineCap = "round";

                        const progressGradient =
                            ctx.createLinearGradient(
                                0,
                                0,
                                width,
                                height
                            );

                        // Progress
                        if (clampedValue > 0) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = cpuUsage.progressColour;

                            ctx.arc(
                                cx,
                                cy,
                                radius,
                                progressStart,
                                progressEnd
                            );

                            ctx.stroke();
                        }


                        // Remaining circle
                        if (clampedValue < cpuUsage.maxValue) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            const remainingStart = progressEnd + gapAngle;

                            const remainingEnd = remainingStart + remainingSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = cpuUsage.remainingColour;

                            ctx.arc(
                                cx,
                                cy,
                                radius,
                                remainingStart,
                                remainingEnd
                            );

                            ctx.stroke();
                        }
                    }
                }

                Text {
                    anchors.centerIn: parent

                    text: cpuUsage.value + "%"

                    color: Colours.text

                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeSmall - 1
                    font.weight: Font.Medium

                    style: Text.Outline
                    styleColor: "#000000"
                }

                onValueChanged: usage.requestPaint()

                onGapDegreesChanged: usage.requestPaint()

                onLineWidthChanged: usage.requestPaint()

                onProgressColourChanged: usage.requestPaint()

                onRemainingColourChanged: usage.requestPaint()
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
                id: cpuTemperature

                property int value: Resources.cpuTemp

                property int lineWidth: Theme.cpuProgressWidth

                implicitWidth: Theme.cpuProgressSize
                implicitHeight: Theme.cpuProgressSize

                readonly property int maxValue: Theme.cpuTempMaxValue

                property int gapDegrees: 
                    value == maxValue || value == 0
                    ? 0
                    : 25

                property color progressStartColour: "#FF85FF"
                property color progressMiddleColour: "#FF85FF"
                property color progressEndColour: "#E74575"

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
                        duration: Theme.cpuProgressDuration
                        easing.type: Easing.OutSine
                    }
                }

                Canvas {
                    id: temperature

                    anchors.fill: parent

                    onPaint: {
                        const ctx = getContext("2d");

                        ctx.clearRect(0, 0, width, height);

                        const cx = width / 2;

                        const cy = height / 2;

                        const radius = Math.min(width, height) / 2 - cpuTemperature.lineWidth / 2;

                        const fullCircle = Math.PI * 2;

                        const startAngle = -Math.PI / 2;

                        const clampedValue = Math.max(0, Math.min(cpuTemperature.maxValue, cpuTemperature.value));

                        const gapAngle = cpuTemperature.gapDegrees * Math.PI / 180;

                        // There are TWO gaps
                        const drawableCircle = fullCircle - (gapAngle * 2);

                        // Percentage of the drawable part
                        const progressSweep = (clampedValue / cpuTemperature.maxValue) * drawableCircle;

                        const remainingSweep = ((cpuTemperature.maxValue - clampedValue) / cpuTemperature.maxValue) * drawableCircle;

                        ctx.lineWidth = cpuTemperature.lineWidth;

                        ctx.lineCap = "round";

                        const progressGradient =
                            ctx.createLinearGradient(
                                0,
                                0,
                                width,
                                height
                            );

                        // Progress
                        if (clampedValue > 0) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = cpuTemperature.progressColour;

                            ctx.arc(
                                cx,
                                cy,
                                radius,
                                progressStart,
                                progressEnd
                            );

                            ctx.stroke();
                        }


                        // Remaining circle
                        if (clampedValue < cpuTemperature.maxValue) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            const remainingStart = progressEnd + gapAngle;

                            const remainingEnd = remainingStart + remainingSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = cpuTemperature.remainingColour;

                            ctx.arc(
                                cx,
                                cy,
                                radius,
                                remainingStart,
                                remainingEnd
                            );

                            ctx.stroke();
                        }
                    }
                }

                Text {
                    anchors {
                        centerIn: parent
                        verticalCenterOffset: 0.5
                    }

                    text: cpuTemperature.value + "°C"

                    color: Colours.text

                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeSmall - 1
                    font.weight: Font.Medium

                    style: Text.Outline
                    styleColor: "#000000"
                }

                onValueChanged: temperature.requestPaint()

                onGapDegreesChanged: temperature.requestPaint()

                onLineWidthChanged: temperature.requestPaint()

                onProgressColourChanged: temperature.requestPaint()

                onRemainingColourChanged: temperature.requestPaint()
            }
        }

        

        // Text {
        //     text: cpuUsage.value + "%"

        //     elide: Text.ElideRight

        //     color: Colours.text

        //     font.family: Theme.fontFamily
        //     font.pixelSize: Theme.fontSizeSmall
        //     font.weight: Font.Medium

        //     style: Text.Outline
        //     styleColor: "#000000"

        //     layer.enabled: true

        //     layer.effect: MultiEffect {
        //         shadowEnabled: true
        //         shadowColor: "#000000"
        //         shadowOpacity: 0.6
        //         shadowBlur: 0.4

        //         shadowHorizontalOffset: 1
        //         shadowVerticalOffset: 1
        //     }

        //     verticalAlignment: Text.AlignVCenter
        //     horizontalAlignment: Text.AlignHCenter
        // }
    }

    // Mouse interaction
    MouseArea {
        id: mouseArea

        hoverEnabled: true

        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor
    }
}
