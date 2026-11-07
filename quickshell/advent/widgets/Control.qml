// Date edited: 03/09/2026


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

    // SIGNALS
    signal controlCenterRequested(string page)

    // CONTROL CENTER STATE
    // Bar.qml should bind this to:
    //
    // controlCenter.opened
    property bool controlCenterOpen: false

    // Actual radius that can be visibly displayed.
    readonly property real effectiveOuterRadius:
        Math.min(
            Theme.containerRadius,
            root.width / 2,
            root.height / 2
        )

    // SIZE
    implicitHeight: innerControlBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerControlBox.implicitWidth + Theme.backgroundContainerWidth

    // Root is only used for geometry.
    color: "transparent"

    // =========================================================
    // OUTER BACKGROUND
    // =========================================================
    //
    // CLOSED
    //
    // ╭──────────────────────────╮
    // │                          │
    // ╰──────────────────────────╯
    //
    //
    // OPEN
    //
    // ╭──────────────────────────╮
    // │                          │
    // └──────────────────────────┘
    //
    //
    // OPENING
    //
    // Both bottom corners begin animating at the same time.
    //
    // Bottom-right:
    // rounded → square
    // finishes after 65ms.
    //
    // Bottom-left:
    // rounded → square
    // finishes after 130ms.
    //
    // This causes the right corner to finish first while
    // keeping the complete transition at the original 130ms.
    //
    //
    // CLOSING
    //
    // Both corners again animate at the same time.
    //
    // Bottom-right:
    // square → rounded
    // finishes after 65ms.
    //
    // Bottom-left:
    // square → rounded
    // finishes after 130ms.

    Rectangle {
        id: outerBackground

        anchors.fill: parent

        // -----------------------------------------------------
        // TOP CORNERS
        // -----------------------------------------------------
        //
        // Always rounded.
        topLeftRadius: root.effectiveOuterRadius
        topRightRadius: root.effectiveOuterRadius

        // -----------------------------------------------------
        // BOTTOM CORNERS
        // -----------------------------------------------------
        //
        // States below control these values.
        bottomLeftRadius: root.effectiveOuterRadius
        bottomRightRadius: root.effectiveOuterRadius

        // -----------------------------------------------------
        // COLOUR
        // -----------------------------------------------------
        color: Qt.rgba(
                Colours.background.r,
                Colours.background.g,
                Colours.background.b,
                Theme.outerContainerOpacity
            )

        antialiasing: true

        // STATES
        states: [
            // CLOSED
            State {
                name: "closed"

                when: !root.controlCenterOpen

                PropertyChanges {
                    target: outerBackground

                    bottomLeftRadius: root.effectiveOuterRadius

                    bottomRightRadius: root.effectiveOuterRadius
                }
            },

            // OPEN
            State {
                name: "open"

                when: root.controlCenterOpen

                PropertyChanges {
                    target: outerBackground

                    bottomLeftRadius: 0

                    bottomRightRadius: 0
                }
            }
        ]

        // TRANSITIONS
        transitions: [
            // OPEN
            //
            // Both animations begin simultaneously.
            //
            // RIGHT:
            //
            // ╯
            // ↓ 65ms
            // ┘
            //
            //
            // LEFT:
            //
            // ╰
            // ↓ 130ms
            // └
            //
            //
            // Since both begin together but the right has
            // half the duration, the shape progresses smoothly
            // instead of snapping and then animating.

            Transition {
                from: "closed"

                to: "open"

                ParallelAnimation {
                    // -----------------------------------------
                    // BOTTOM-RIGHT
                    // -----------------------------------------
                    //
                    // Smoothly becomes square first.
                    NumberAnimation {
                        target: outerBackground

                        property: "bottomRightRadius"

                        from: root.effectiveOuterRadius

                        to: 0


                        duration: 180

                        easing.type: Easing.OutQuad
                    }

                    // -----------------------------------------
                    // BOTTOM-LEFT
                    // -----------------------------------------
                    //
                    // Starts at the same time but takes the
                    // full original 130ms to become square.
                    NumberAnimation {
                        target: outerBackground

                        property: "bottomLeftRadius"

                        from: root.effectiveOuterRadius

                        to: 0

                        duration: 320

                        easing.type: Easing.OutQuad
                    }
                }
            },

            // CLOSE
            //
            // Same timing relationship in reverse geometry.
            //
            // Both corners begin rounding simultaneously.
            //
            // Bottom-right finishes first after 65ms.
            // Bottom-left finishes after 130ms.
            Transition {
                from: "open"

                to: "closed"

                ParallelAnimation {
                    // -----------------------------------------
                    // BOTTOM-RIGHT
                    // -----------------------------------------
                    NumberAnimation {
                        target: outerBackground

                        property: "bottomRightRadius"

                        from: 0

                        to: root.effectiveOuterRadius

                        duration: 200

                        easing.type: Easing.InQuad
                    }

                    // -----------------------------------------
                    // BOTTOM-LEFT
                    // -----------------------------------------
                    NumberAnimation {
                        target: outerBackground

                        property: "bottomLeftRadius"


                        from: 0

                        to: root.effectiveOuterRadius

                        duration: 130

                        easing.type: Easing.InQuad
                    }
                }
            }
        ]
    }

    // INNER SHADOW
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

    // INNER CONTROL BOX
    //
    // This stays rounded at all times.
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

        // WIDGETS
        RowLayout {
            anchors {
                horizontalCenter: parent.horizontalCenter

                verticalCenter: parent.verticalCenter
            }

            spacing: 0

            Notification {

            }

            Wifi {

            }

            Microphone {

            }

            Volume {
                id: volumeWidget

                onControlCenterRequested: page => {
                    root.controlCenterRequested(
                        page
                    );
                }
            }
        }
    }
}