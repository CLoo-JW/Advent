// Date edited: 24/08/2026


import Quickshell
import QtQuick
import QtQuick.Layouts

import qs.widgets
import qs.theme

Scope {
    // Creates a copy on every monitor
    Variants {
        model: Quickshell.screens

        delegate: PanelWindow {
            id: barWindow

            // Passed monitors
            required property var modelData

            // Assigns the panel to the specific screen
            screen: modelData

            anchors {
                top: true
                left: true
                right: true
            }

            color: "transparent"

            implicitHeight: Theme.barHeight
            exclusiveZone: Theme.barHeight

            Rectangle {
                anchors.centerIn: parent

                anchors.fill: parent

                color: "transparent"           

                // Bar item layout
                RowLayout {
                    anchors.fill: parent

                    // Internal padding
                    anchors.leftMargin: Theme.horizontalPadding
                    anchors.rightMargin: Theme.horizontalPadding

                    // Spacing of bar items
                    spacing: Theme.widgetSpacing

                    // Left
                    Item {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        
                        RowLayout {
                            anchors {
                                left: parent.left
                                verticalCenter: parent.verticalCenter
                            }

                            // Search, stats and media
                        }
                    }

                    // Center
                    Item {
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        Rectangle {
                            id: outerWorkspaceBox

                            anchors {
                                horizontalCenter: parent.horizontalCenter
                                bottom: parent.bottom
                            }

                            implicitHeight: innerWorkspaceBox.implicitHeight + 6
                            implicitWidth: innerWorkspaceBox.implicitWidth + 7

                            radius: 50

                            color: Qt.rgba(
                                Colours.background.r,
                                Colours.background.g,
                                Colours.background.b,
                                0.75
                            )

                            Rectangle {
                                id: innerWorkspaceBox

                                anchors.centerIn: parent

                                implicitHeight: 32
                                implicitWidth: 190

                                radius: 50

                                color: Qt.rgba(
                                    Colours.surface.r,
                                    Colours.surface.g,
                                    Colours.surface.b,
                                    0.9
                                )

                                // Workspaces
                                Workspaces {
                                    anchors.centerIn: parent

                                    screen: barWindow.screen

                                    workspaceIds:
                                        barWindow.screen.name == "HDMI-A-2"
                                        ? [1, 2, 3, 4, 5]
                                        : [6, 7, 8, 9, 10]
                                }
                            }
                        }
                    }

                    // Right
                    Item {
                        Layout.fillWidth: true
                        Layout.fillHeight: true
                        
                        RowLayout {
                            anchors {
                                right: parent.right
                                verticalCenter: parent.verticalCenter
                            }

                            // Power, date/time, audio, network, notification, tray
                        }
                    }
                }
            }

            
        }
    }
}