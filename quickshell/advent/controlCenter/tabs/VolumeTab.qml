// Date edited: 02/09/2026
// Sample Volume page matching the supplied reference layout.

import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import Quickshell
import Quickshell.Widgets

import qs.theme
import qs.services

Item {
    id: root

    // ---------------------------------------------------------
    // APPLICATION STREAMS
    // ---------------------------------------------------------
    //
    // Bind this later to your PipeWire application-stream model.
    // Expected fields per entry:
    //
    // {
    //     name: "Spotify (Launcher)",
    //     subtitle: "- Spotify",
    //     icon: "spotify-client",
    //     volume: 0.5,
    //     muted: false
    // }

    property var applicationStreams: []

    readonly property color cardColour:
        Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            0.64
        )

    readonly property color cardBorderColour: Colours.surfaceVariant

    readonly property color mutedTextColour:
        Qt.rgba(
            Colours.text.r,
            Colours.text.g,
            Colours.text.b,
            0.56
        )

    // ---------------------------------------------------------
    // MAIN PAGE
    // ---------------------------------------------------------

    ColumnLayout {
        anchors.fill: parent
        spacing: 12

        Rectangle {
            Layout.fillWidth: true
            Layout.preferredHeight: 124

            radius: 20
            color: root.cardBorderColour

            border.width: 3
            border.color: root.mutedTextColour
            
        }

        // -----------------------------------------------------
        // HEADER
        // -----------------------------------------------------

        // Text {
        //     Layout.leftMargin: 2

        //     text: "Volume"
        //     color: Colours.primary

        //     font.family: Theme.fontFamily
        //     font.pixelSize: 22
        //     font.weight: Font.Bold
        // }

        // // -----------------------------------------------------
        // // OUTPUT CARD
        // // -----------------------------------------------------

        // Rectangle {
        //     Layout.fillWidth: true
        //     Layout.preferredHeight: 124

        //     radius: 20
        //     color: root.cardColour

        //     border.width: 3
        //     border.color: root.cardBorderColour

        //     ColumnLayout {
        //         anchors.fill: parent
        //         anchors.margins: 14
        //         spacing: 5

        //         Text {
        //             text: "Output"
        //             color: Colours.text

        //             font.family: Theme.fontFamily
        //             font.pixelSize: 16
        //             font.weight: Font.Bold
        //         }

        //         Text {
        //             Layout.fillWidth: true

        //             text:
        //                 Audio.outputAvailable
        //                 ? Audio.outputName
        //                 : "No output device"

        //             color: root.mutedTextColour
        //             elide: Text.ElideRight

        //             font.family: Theme.fontFamily
        //             font.pixelSize: 13
        //         }

        //         RowLayout {
        //             Layout.fillWidth: true
        //             Layout.preferredHeight: 34
        //             spacing: 10

        //             Slider {
        //                 id: outputSlider

        //                 Layout.fillWidth: true

        //                 from: 0
        //                 to: 1

        //                 value: Audio.outputVolume
        //                 enabled: Audio.outputAvailable

        //                 onMoved:
        //                     Audio.setOutputVolume(value)

        //                 background: Rectangle {
        //                     x: outputSlider.leftPadding
        //                     y:
        //                         outputSlider.topPadding
        //                         + outputSlider.availableHeight / 2
        //                         - height / 2

        //                     width: outputSlider.availableWidth
        //                     height: 8
        //                     radius: 4

        //                     color:
        //                         Qt.rgba(
        //                             Colours.surfaceVariant.r,
        //                             Colours.surfaceVariant.g,
        //                             Colours.surfaceVariant.b,
        //                             0.78
        //                         )

        //                     Rectangle {
        //                         width:
        //                             outputSlider.visualPosition
        //                             * parent.width

        //                         height: parent.height
        //                         radius: parent.radius
        //                         color: Colours.primary
        //                     }
        //                 }

        //                 handle: Rectangle {
        //                     x:
        //                         outputSlider.leftPadding
        //                         + outputSlider.visualPosition
        //                         * (
        //                             outputSlider.availableWidth
        //                             - width
        //                         )

        //                     y:
        //                         outputSlider.topPadding
        //                         + outputSlider.availableHeight / 2
        //                         - height / 2

        //                     width: 4
        //                     height: 26
        //                     radius: 2
        //                     color: Colours.primary
        //                 }
        //             }

        //             Text {
        //                 Layout.preferredWidth: 42
        //                 horizontalAlignment: Text.AlignRight

        //                 text: Audio.outputPercent + "%"
        //                 color: Colours.text

        //                 font.family: Theme.fontFamily
        //                 font.pixelSize: 14
        //                 font.weight: Font.Bold
        //             }

        //             Rectangle {
        //                 Layout.preferredWidth: 34
        //                 Layout.preferredHeight: 30

        //                 radius: 8
        //                 color: "transparent"

        //                 border.width: 1
        //                 border.color: Colours.surfaceVariant

        //                 IconImage {
        //                     anchors.centerIn: parent
        //                     implicitWidth: 20
        //                     implicitHeight: 20

        //                     source:
        //                         Quickshell.iconPath(
        //                             Audio.outputMuted
        //                             ? "audio-volume-muted-symbolic"
        //                             : "audio-volume-high-symbolic"
        //                         )
        //                 }

        //                 MouseArea {
        //                     anchors.fill: parent
        //                     cursorShape: Qt.PointingHandCursor

        //                     // Connect your existing output-mute function here.
        //                     // Example:
        //                     // onClicked: Audio.toggleOutputMute()
        //                 }
        //             }
        //         }
        //     }
        // }

        // // -----------------------------------------------------
        // // APPLICATIONS CARD
        // // -----------------------------------------------------

        // Rectangle {
        //     Layout.fillWidth: true
        //     Layout.fillHeight: true

        //     radius: 20
        //     color: root.cardColour

        //     border.width: 3
        //     border.color: root.cardBorderColour

        //     ColumnLayout {
        //         anchors.fill: parent
        //         anchors.margins: 14
        //         spacing: 10

        //         Text {
        //             text: "Applications"
        //             color: Colours.text

        //             font.family: Theme.fontFamily
        //             font.pixelSize: 16
        //             font.weight: Font.Bold
        //         }

        //         // Empty placeholder until application PipeWire
        //         // streams are connected.
        //         Item {
        //             Layout.fillWidth: true
        //             Layout.fillHeight: true

        //             visible:
        //                 root.applicationStreams.length === 0

        //             Text {
        //                 anchors.centerIn: parent
        //                 width: parent.width - 30

        //                 horizontalAlignment: Text.AlignHCenter
        //                 wrapMode: Text.WordWrap

        //                 text:
        //                     "Connect applicationStreams to your PipeWire stream model"

        //                 color: root.mutedTextColour

        //                 font.family: Theme.fontFamily
        //                 font.pixelSize: 13
        //             }
        //         }

        //         ColumnLayout {
        //             Layout.fillWidth: true
        //             Layout.fillHeight: true

        //             visible:
        //                 root.applicationStreams.length > 0

        //             spacing: 10

        //             Repeater {
        //                 model: root.applicationStreams

        //                 delegate: Item {
        //                     required property int index
        //                     required property var modelData

        //                     Layout.fillWidth: true
        //                     Layout.preferredHeight: 58

        //                     RowLayout {
        //                         anchors.fill: parent
        //                         spacing: 10

        //                         IconImage {
        //                             Layout.preferredWidth: 34
        //                             Layout.preferredHeight: 34

        //                             source:
        //                                 Quickshell.iconPath(
        //                                     modelData.icon
        //                                     || "application-x-executable"
        //                                 )
        //                         }

        //                         ColumnLayout {
        //                             Layout.fillWidth: true
        //                             spacing: 4

        //                             Text {
        //                                 Layout.fillWidth: true

        //                                 text:
        //                                     (modelData.name || "Application")
        //                                     + " "
        //                                     + (modelData.subtitle || "")

        //                                 color: Colours.text
        //                                 elide: Text.ElideRight

        //                                 font.family: Theme.fontFamily
        //                                 font.pixelSize: 13
        //                                 font.weight: Font.Medium
        //                             }

        //                             Slider {
        //                                 id: appSlider

        //                                 Layout.fillWidth: true

        //                                 from: 0
        //                                 to: 1
        //                                 value: modelData.volume || 0

        //                                 background: Rectangle {
        //                                     x: appSlider.leftPadding
        //                                     y:
        //                                         appSlider.topPadding
        //                                         + appSlider.availableHeight / 2
        //                                         - height / 2

        //                                     width: appSlider.availableWidth
        //                                     height: 7
        //                                     radius: 3.5

        //                                     color:
        //                                         Qt.rgba(
        //                                             Colours.surfaceVariant.r,
        //                                             Colours.surfaceVariant.g,
        //                                             Colours.surfaceVariant.b,
        //                                             0.78
        //                                         )

        //                                     Rectangle {
        //                                         width:
        //                                             appSlider.visualPosition
        //                                             * parent.width

        //                                         height: parent.height
        //                                         radius: parent.radius
        //                                         color: Colours.primary
        //                                     }
        //                                 }

        //                                 handle: Rectangle {
        //                                     x:
        //                                         appSlider.leftPadding
        //                                         + appSlider.visualPosition
        //                                         * (
        //                                             appSlider.availableWidth
        //                                             - width
        //                                         )

        //                                     y:
        //                                         appSlider.topPadding
        //                                         + appSlider.availableHeight / 2
        //                                         - height / 2

        //                                     width: 4
        //                                     height: 24
        //                                     radius: 2
        //                                     color: Colours.primary
        //                                 }

        //                                 // When your stream objects expose a setter:
        //                                 // onMoved: modelData.setVolume(value)
        //                             }
        //                         }

        //                         Text {
        //                             Layout.preferredWidth: 42
        //                             horizontalAlignment: Text.AlignRight

        //                             text:
        //                                 Math.round(
        //                                     (modelData.volume || 0) * 100
        //                                 ) + "%"

        //                             color: Colours.text

        //                             font.family: Theme.fontFamily
        //                             font.pixelSize: 13
        //                             font.weight: Font.Bold
        //                         }

        //                         Rectangle {
        //                             Layout.preferredWidth: 34
        //                             Layout.preferredHeight: 30

        //                             radius: 8
        //                             color: "transparent"

        //                             border.width: 1
        //                             border.color: Colours.surfaceVariant

        //                             IconImage {
        //                                 anchors.centerIn: parent
        //                                 implicitWidth: 19
        //                                 implicitHeight: 19

        //                                 source:
        //                                     Quickshell.iconPath(
        //                                         modelData.muted
        //                                         ? "audio-volume-muted-symbolic"
        //                                         : "audio-volume-high-symbolic"
        //                                     )
        //                             }
        //                         }
        //                     }
        //                 }
        //             }
        //         }
        //     }
        // }
    }
}