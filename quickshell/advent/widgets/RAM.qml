// Date edited: 01/09/2026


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
    implicitWidth: Theme.ramInnerWidth

    radius: Theme.containerRadius

    color: mouseArea.containsMouse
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
            horizontalCenterOffset: 5.5
        }

        spacing: Theme.ramIconSpacing

        Item {
            implicitWidth: Theme.ramIconSize
            implicitHeight: Theme.ramIconSize

            // Normal icon
            IconImage {
                implicitSize: Theme.ramIconSize

                source: "file://" + Quickshell.shellPath("assets/ramIcon.svg")

                opacity: mouseArea.containsMouse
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
                implicitSize: Theme.ramIconSize

                source: "file://" + Quickshell.shellPath("assets/ramIconHover.svg")

                opacity: mouseArea.containsMouse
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
            spacing: Theme.ramProgressSpacing

            Item {
                id: ramUsage

                property int value: Resources.ramUsage

                property int lineWidth: Theme.ramProgressWidth

                implicitWidth: Theme.ramProgressSize
                implicitHeight: Theme.ramProgressSize

                readonly property int maxValue: Theme.ramUsageMaxValue

                property int gapDegrees: value == maxValue || value == 0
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
                        duration: Theme.ramProgressDuration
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

                        const radius = Math.min(width, height) / 2 - ramUsage.lineWidth / 2;

                        const fullCircle = Math.PI * 2;

                        const startAngle = -Math.PI / 2;

                        const clampedValue = Math.max(0, Math.min(ramUsage.maxValue, ramUsage.value));

                        const gapAngle = ramUsage.gapDegrees * Math.PI / 180;

                        // There are TWO gaps
                        const drawableCircle = fullCircle - (gapAngle * 2);

                        // Percentage of the drawable part
                        const progressSweep = (clampedValue / ramUsage.maxValue) * drawableCircle;

                        const remainingSweep = ((ramUsage.maxValue - clampedValue) / ramUsage.maxValue) * drawableCircle;

                        ctx.lineWidth = ramUsage.lineWidth;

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

                            ctx.strokeStyle = ramUsage.progressColour;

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
                        if (clampedValue < ramUsage.maxValue) {
                            const progressStart = startAngle + gapAngle / 2;

                            const progressEnd = progressStart + progressSweep;

                            const remainingStart = progressEnd + gapAngle;

                            const remainingEnd = remainingStart + remainingSweep;

                            ctx.beginPath();

                            ctx.strokeStyle = ramUsage.remainingColour;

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

                    text: ramUsage.value + "%"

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

            Text {
                Layout.preferredWidth: Theme.ramTextWidth

                text: Resources.ramUsedText

                color: Colours.text

                font.family: Theme.fontFamily
                font.pixelSize: Theme.fontSizeSmall
                font.weight: Font.Medium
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
