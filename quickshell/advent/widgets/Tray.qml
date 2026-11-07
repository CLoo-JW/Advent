// Date edited: 30/08/2026


import QtQuick
import QtQuick.Layouts
import QtQuick.Effects

import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import Quickshell.Services.SystemTray

import qs.theme
import qs.services

Rectangle {
    id: root

    // Place where the tray items are shown
    required property var barWindow

    implicitHeight: innerTrayBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerTrayBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerTrayBox

        radius: innerTrayBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerTrayBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.trayInnerWidth

        radius: Theme.containerRadius

        
        color: Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            Theme.innerContainerOpacity
        )

        RowLayout {
            id: trayRow

            spacing: Theme.traySpacing

            // Repeats for each item
            Repeater {
                // Stores all tray items
                model: SystemTray.items

                delegate: Rectangle {
                    id: trayButton

                    // Stores one tray item
                    required property var modelData
                    readonly property var trayItem: modelData 

                    // App specific highlisghts
                    readonly property color glowColor: {
                        const name = trayItem.title.toLowerCase();

                        if (name.includes("spotify")) {
                            return "#1ED760";
                        }
                            
                        // if (name.includes("discord")) {
                        //     return "#5865F2";
                        // }
                            
                        if (name.includes("steam")) {
                            return "#f2f5f7";
                        }
                            
                        return Colours.tertiary;
                    }

                    // Tray item container sizing
                    implicitHeight: Theme.innerHeight
                    implicitWidth: Theme.trayItemWidth
                    radius: Theme.buttonRadius

                    color: mouseArea.containsMouse
                            ? Colours.surfaceVariant
                            : "transparent"

                    // Image for tray item
                    IconImage {
                        anchors.centerIn: parent

                        implicitSize: Theme.trayItemSize

                        source: trayButton.trayItem.icon

                        layer.enabled: true

                        layer.effect: MultiEffect {
                            shadowEnabled: true

                            shadowColor: glowColor

                            shadowOpacity: mouseArea.containsMouse
                                            ? 0.5
                                            : 0.0

                            shadowBlur: mouseArea.containsMouse
                                         ? 0.5
                                         : 0.0

                            shadowScale: mouseArea.containsMouse
                                          ? 1.2
                                          : 1.0

                            shadowHorizontalOffset: 0
                            shadowVerticalOffset: 0

                            Behavior on shadowOpacity {
                                NumberAnimation {
                                    duration: Theme.trayGlowDuration
                                    easing.type: Easing.OutSine
                                }
                            }

                            Behavior on shadowBlur {
                                NumberAnimation {
                                    duration: Theme.trayGlowDuration
                                    easing.type: Easing.OutSine
                                }
                            }

                            Behavior on shadowScale {
                                NumberAnimation {
                                    duration: Theme.trayGlowDuration
                                    easing.type: Easing.OutSine
                                }
                            }
                        }
                    }

                    // Mouse interaction
                    MouseArea {
                        id: mouseArea

                        anchors.fill: parent

                        hoverEnabled: true

                        acceptedButtons: Qt.LeftButton |
                                         Qt.RightButton |
                                         Qt.MiddleButton
                        
                        cursorShape: Qt.PointingHandCursor

                        // Sets on click events
                        onClicked: mouse => {
                            if (mouse.button === Qt.LeftButton) {
                                if (trayButton.trayItem.onlyMenu) {
                                    trayButton.openMenu();
                                }
                                else {
                                    trayButton.trayItem.activate();
                                }
                            }
                            else if (mouse.button === Qt.RightButton) {
                                trayButton.openMenu();
                            }
                            else if (mouse.Button === Qt.MiddleButton) {
                                trayButton.trayItem.secondaryActivate();
                            }
                        }
                    }


                    // Adds the tray menu to bar
                    function openMenu() {
                        if (!trayItem.hasMenu) {
                            return;
                        }
                            
                        const rect = root.barWindow.itemRect(trayButton);

                        trayItem.display(root.barWindow, rect.x, rect.y + rect.height);
                    }
                    

                    Behavior on color {
                        ColorAnimation {
                            duration: Theme.containerHighlightDuration
                            easing.type: Easing.OutSine
                        }
                    }
                }
            }
        }
    }
}
