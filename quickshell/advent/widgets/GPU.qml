// Date edited: 31/08/2026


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

                Canvas {
                    id: usage

                    anchors.fill: parent

                    onPaint: {
                        const ctx = getContext("2d");

                        ctx.clearRect(0, 0, width, height);

                        const cx = width / 2;

                        const cy = height / 2;

                        const radius = Math.min(width, height) / 2 - gpuUsage.lineWidth / 2;

                        const fullCircle = Math.PI * 2;

                        const startAngle = -Math.PI / 2;

                        const clampedValue = Math.max(0, Math.min(gpuUsage.maxValue, gpuUsage.value));

                        const gapAngle = gpuUsage.gapDegrees * Math.PI / 180;

                        // There are TWO gaps
                        const drawableCircle = fullCircle - (gapAngle * 2);

                        // Percentage of the drawable part
                        const progressSweep = (clampedValue / gpuUsage.maxValue) * drawableCircle;

                        const remainingSweep = ((gpuUsage.maxValue - clampedValue) / gpuUsage.maxValue) * drawableCircle;

                        ctx.lineWidth = gpuUsage.lineWidth;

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

                            ctx.strokeStyle = gpuUsage.progressColour;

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
                        if (clampedValue < gpuUsage.maxValue) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            const remainingStart = progressEnd + gapAngle;

                            const remainingEnd = remainingStart + remainingSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = gpuUsage.remainingColour;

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

                    text: gpuUsage.value + "%"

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

                Canvas {
                    id: temperature

                    anchors.fill: parent

                    onPaint: {
                        const ctx = getContext("2d");

                        ctx.clearRect(0, 0, width, height);

                        const cx = width / 2;

                        const cy = height / 2;

                        const radius = Math.min(width, height) / 2 - gpuTemperature.lineWidth / 2;

                        const fullCircle = Math.PI * 2;

                        const startAngle = -Math.PI / 2;

                        const clampedValue = Math.max(0, Math.min(gpuTemperature.maxValue, gpuTemperature.value));

                        const gapAngle = gpuTemperature.gapDegrees * Math.PI / 180;

                        // There are TWO gaps
                        const drawableCircle = fullCircle - (gapAngle * 2);

                        // Percentage of the drawable part
                        const progressSweep = (clampedValue / gpuTemperature.maxValue) * drawableCircle;

                        const remainingSweep = ((gpuTemperature.maxValue - clampedValue) / gpuTemperature.maxValue) * drawableCircle;

                        ctx.lineWidth = gpuTemperature.lineWidth;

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

                            ctx.strokeStyle = gpuTemperature.progressColour;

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
                        if (clampedValue < gpuTemperature.maxValue) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            const remainingStart = progressEnd + gapAngle;

                            const remainingEnd = remainingStart + remainingSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = gpuTemperature.remainingColour;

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

                    text: gpuTemperature.value + "°C"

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

        
    }

    // Mouse interaction
    MouseArea {
        id: mouseArea

        hoverEnabled: true

        anchors.fill: parent

        cursorShape: Qt.PointingHandCursor
    }
}
