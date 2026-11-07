// Date edited: 03/09/2026


import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import QtQuick.Layouts

import qs.widgets
import qs.theme
import qs.services
import qs.controlCenter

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

            ControlCenter {
                id: controlCenter
            }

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
                                leftMargin: -10
                            }

                            Menu {}

                            Statistics {}

                            Player {
                                visible: Media.available
                            }

                            // stats and media
                        }
                    }

                    // Center
                    Item {
                        Layout.fillWidth: true
                        Layout.fillHeight: true

                        // Rectangle {
                        //     anchors.fill: parent
                        //     color: "transparent"
                        //     border.width: 1
                        //     border.color: "red"
                        // }

                        // Workspaces
                        Workspaces {
                            anchors.centerIn: parent

                            screen: barWindow.screen

                            // Bind workspaces to monitor starting with main
                            workspaceIds:
                                barWindow.screen.name == "HDMI-A-2"
                                ? [1, 2, 3, 4, 5]
                                : [6, 7, 8, 9, 10]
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
                                rightMargin: -10
                            }

                            spacing: Theme.widgetSpacing

                            Tray {
                                barWindow: barWindow
                                visible: 
                                    SystemTray.items.values.length > 0
                                    ? true
                                    : false
                            }

                            Control {
                                id: controlWidget

                                controlCenterOpen: controlCenter.opened

                                onControlCenterRequested: page => {
                                    controlCenter.togglePage(
                                        page,
                                        controlWidget
                                    );
                                }
                            }

                            Clock {}

                            Power {}

                            // date/time, audio, network, notification, tray
                        }
                    }
                }
            }

            
        }
    }
}