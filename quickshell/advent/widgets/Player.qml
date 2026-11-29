// Date edited: 02/09/2026
// Needs to be reviewed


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

    implicitHeight: innerPlayerBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerPlayerBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerPlayerBox

        radius: innerPlayerBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerPlayerBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.playerTextWidth < 150
                        ? (260 + 5) - (150 - Theme.playerTextWidth)
                        : 260

        radius: Theme.containerRadius

        color: mouseArea.containsMouse
            ? Colours.surfaceVariant
            : Qt.rgba(
                Colours.surface.r,
                Colours.surface.g,
                Colours.surface.b,
                Theme.innerContainerOpacity
            )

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
            }

            spacing: 10

            Item {
                id: mediaImage

                implicitWidth: 22
                implicitHeight: 22

                visible: Media.artUrl

                Item {
                    width: mediaImage.width * 4
                    height: mediaImage.height * 4

                    anchors.centerIn: parent

                    scale: 0.25

                    Image {
                        id: image

                        anchors.fill: parent

                        source: Media.artUrl

                        sourceSize: Qt.size(176, 176)

                        cache: false

                        asynchronous: true

                        fillMode: Image.PreserveAspectCrop

                        smooth: true
                        mipmap: true

                        layer.enabled: true
                        layer.smooth: true
                        layer.mipmap: true

                        layer.effect: MultiEffect {
                            maskEnabled: true
                            maskSource: circleMask
                        }
                    }

                    Rectangle {
                        id: circleMask

                        anchors.fill: parent

                        radius: width / 2

                        color: "white"

                        antialiasing: true

                        visible: false

                        layer.enabled: true
                        layer.smooth: true
                    }
                }

                Item {
                    id: ring

                    width: mediaImage.width * 4
                    height: mediaImage.height * 4

                    anchors.centerIn: parent
                    scale: 0.25

                    property real ringWidth: 4

                    Rectangle {
                        anchors.centerIn: parent

                        width: parent.width + ring.ringWidth * 2
                        height: parent.height + ring.ringWidth * 2

                        color: "transparent"

                        radius: width / 2

                        border.width: ring.ringWidth
                        border.color: 
                            mouseArea.containsMouse
                            ? Colours.surfaceVariant
                            : Qt.rgba(
                                Colours.surface.r,
                                Colours.surface.g,
                                Colours.surface.b,
                                Theme.innerContainerOpacity
                            )

                        antialiasing: true
                    }
                }
            }

            Item {
                id: titleContainer

                implicitWidth: Media.artUrl
                                ? Theme.playerTextWidth < 150
                                    ? Theme.playerTextWidth + 5
                                    : 150
                                : 182
                implicitHeight: Theme.innerHeight

                clip: true

                Text {
                    id: titleText

                    anchors {
                        left: parent.left
                        right: parent.right
                        top: parent.top
                        bottom: parent.bottom
                    }

                    verticalAlignment: Text.AlignVCenter

                    opacity: !mouseArea.containsMouse || (titleText.implicitWidth < titleContainer.width)
                                ? 1.0
                                : 0.0

                    wrapMode: Text.NoWrap

                    elide: Theme.playerTextWidth < 150
                            ? Text.ElideNone
                            : Text.ElideRight

                    text: Media.artist != ""
                            ? Media.title + " - " + Media.artist
                            : Media.title

                    color: Colours.text

                    font.family: Theme.fontFamily
                    font.pixelSize: Theme.fontSizeNormal
                    font.weight: Font.Medium
                }

                Row {
                    id: scrollingRow

                    anchors.verticalCenter: parent.verticalCenter

                    opacity: mouseArea.containsMouse && (titleText.implicitWidth > titleContainer.width)
                                ? 1.0
                                : 0.0

                    spacing: 5

                    Text {
                        id: scrollingText

                        wrapMode: Text.NoWrap

                        text: 
                            Media.artist != ""
                            ? Media.title + " - " + Media.artist
                            : Media.title

                        transform: Translate {
                            y: 0.5
                        }

                        color: Colours.text

                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeNormal
                        font.weight: Font.Medium
                    }

                    Text {
                        text: Media.artist != ""
                                ? Media.title + " - " + Media.artist
                                : Media.title

                        transform: Translate {
                            y: 0.5
                        }

                        wrapMode: Text.NoWrap

                        color: Colours.text

                        font.family: Theme.fontFamily
                        font.pixelSize: Theme.fontSizeNormal
                        font.weight: Font.Medium
                    }
                }

                SequentialAnimation {
                    id: scrollingAnimation

                     // Pause before scrolling begins.
                    PauseAnimation {
                        duration: 200
                    }

                    NumberAnimation {
                        target: scrollingRow

                        property: "x"

                        from: 0

                        to: -(scrollingText.implicitWidth + scrollingRow.spacing)

                        duration: Math.max(3000, (scrollingText.implicitWidth + scrollingRow.spacing) * 25)

                        easing.type: Easing.Linear

                        loops: Animation.Infinite
                    }
                }
            }
            
            Item {
                id: audioWaves

                transform: Translate {
                    y: -1
                    x: -3
                }

                readonly property int barCount: Visualiser.barCount

                property double barWidth: 1.5
                property int barSpacing: 4

                property int minBarHeight: 3
                property int maxBarHeight: 18

                implicitWidth: (barCount * barWidth) + ((barCount - 1) * barSpacing)
                implicitHeight: maxBarHeight

                Row {
                    anchors.fill: parent

                    spacing: audioWaves.barSpacing

                    Repeater {
                        model: audioWaves.barCount

                        delegate: Item {
                            width: audioWaves.barWidth

                            height: audioWaves.maxBarHeight

                            // Slightly exaggerates quiet frequencies.
                            readonly property real visualValue: Math.pow(Visualiser.values[index], 0.7)

                            Rectangle {
                                width: parent.width
                                height: Media.playing
                                        ? audioWaves.minBarHeight + (visualValue * (audioWaves.maxBarHeight - audioWaves.minBarHeight))
                                        : audioWaves.minBarHeight

                                anchors.bottom: parent.bottom

                                radius: width / 2
                                antialiasing: true

                                gradient: Gradient {
                                    GradientStop {
                                        position: 0.0
                                        color: Colours.extra
                                    }
                                    GradientStop {
                                        position: 1.0
                                        color: Colours.secondary
                                    }
                                }

                                Behavior on height {
                                    NumberAnimation {
                                        duration: 70
                                        easing.type: Easing.OutSine
                                    }
                                }
                            }
                        }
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

            acceptedButtons: Qt.LeftButton | 
                             Qt.RightButton |
                             Qt.MiddleButton |
                             Qt.XButton1 |
                             Qt.XButton2

            onEntered: {
                if (titleText.implicitWidth > titleContainer.width) {
                    scrollingRow.x = 0;
                    scrollingAnimation.restart();
                }
            }

            onExited: {
                scrollingAnimation.stop();
                scrollingRow.x = 0;
            }

            onClicked: mouse => {
                if (mouse.button === Qt.LeftButton) {
                    // Media center opens
                }
                else if (mouse.button === Qt.RightButton) {
                    Media.togglePlaying();
                }
                else if (mouse.button === Qt.MiddleButton) {
                    Media.closePlayer();
                }
                else if (mouse.button === Qt.XButton1) {
                    Media.previous();
                }
                else if (mouse.button === Qt.XButton2) {
                    Media.next();
                }
            }

            onWheel: wheel => {
                if (wheel.angleDelta.y > 0) {
                    Media.scrollUpAudio();
                }
                else if (wheel.angleDelta.y < 0) {
                    Media.scrollDownAudio();
                }
                    
                wheel.accepted = true;
            }
        }
    }
}
