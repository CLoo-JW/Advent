// Date edited: 27/08/2026


import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland
import QtQuick.Effects

import qs.theme

Rectangle {
    id: root

    required property var screen
    required property var workspaceIds

    implicitHeight: innerWorkspaceBox.implicitHeight + Theme.backgroundContainerHeight
    implicitWidth: innerWorkspaceBox.implicitWidth + Theme.backgroundContainerWidth

    radius: Theme.containerRadius

    color: Qt.rgba(
        Colours.background.r,
        Colours.background.g,
        Colours.background.b,
        Theme.outerContainerOpacity
    )

    RectangularShadow {
        anchors.fill: innerWorkspaceBox

        radius: innerWorkspaceBox.radius

        blur: 4
        spread: 0

        offset.x: 1.5
        offset.y: 3

        color: "#000000"

        opacity: 0.4
    }

    Rectangle {
        id: innerWorkspaceBox

        anchors.centerIn: parent

        implicitHeight: Theme.innerHeight
        implicitWidth: Theme.workspaceInnerWidth

        radius: Theme.containerRadius

        color: 
        Qt.rgba(
            Colours.surface.r,
            Colours.surface.g,
            Colours.surface.b,
            Theme.innerContainerOpacity
        )

        anchors.horizontalCenterOffset: -0.5

        RowLayout {
            id: workspaceRow

            anchors.centerIn: parent

            spacing: Theme.workspaceSpacing

            anchors.verticalCenterOffset: 0.5

            // Activate workspaces
            function activateWorkspace(workspaceId) {
                const workspace = Hyprland.workspaces.values.find(ws => ws.id === workspaceId);

                // Activates found workspaces
                if (workspace) {
                    workspace.activate();
                    return;
                }

                // Create workspace if did not exist
                Hyprland.dispatch('hl.dsp.focus({ workspace = "' + workspaceId + '" })');
            }

            // Creates each individual workspace button
            Repeater {
                model: root.workspaceIds.length

                delegate: Rectangle {
                    id: workspaceButton

                    required property int index

                    // Get workspace and its ID
                    readonly property int workspaceId: root.workspaceIds[index]
                    readonly property var workspace: 
                        Hyprland.workspaces.values.find(
                            ws => ws.id === workspaceId
                        )

                    // Workspace state
                    readonly property bool isActive: 
                        workspace 
                        ? workspace.active
                        : false
                    readonly property bool isOccupied:
                        workspace
                        ? workspace.toplevels.values.length > 0
                        : false

                    // Size & Shape
                    implicitHeight: Theme.workspaceHeight
                    implicitWidth: Theme.workspaceWidth
                    radius: Theme.workspaceRadius

                    color: "transparent"

                    Item {
                        anchors.centerIn: parent

                        implicitWidth: Theme.powerButtonIconSize
                        implicitHeight: Theme.powerButtonIconSize

                        // Active icon
                        IconImage {
                            anchors.centerIn: parent

                            implicitSize: Theme.workspaceActiveIconSize

                            opacity: 
                                mouseArea.containsMouse
                                ? 0.0
                                : workspaceButton.isActive
                                    ? 1.0
                                    : 0.0

                            source: "file://" + Quickshell.shellPath("assets/adventWorkspaceActive.svg")

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: Theme.iconSwitchDuration
                                    easing.type: Easing.OutSine
                                }
                            }
                        }

                        // Inactive icon
                        IconImage {
                            anchors.centerIn: parent

                            implicitSize: Theme.workspaceInactiveIconSize

                            opacity: 
                                mouseArea.containsMouse
                                ? 0.0
                                : workspaceButton.isActive
                                    ? 0.0
                                    : workspaceButton.isOccupied
                                        ? 1.0
                                        : Theme.workspaceUnoccupiedOpacity

                            source: "file://" + Quickshell.shellPath("assets/adventWorkspaceInactive.svg")

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: Theme.iconSwitchDuration
                                    easing.type: Easing.OutSine
                                }
                            }
                        }

                        // Hover icon
                        IconImage {
                            anchors.centerIn: parent

                            implicitSize: 
                                workspaceButton.isActive
                                ? Theme.workspaceActiveIconSize + 0.5
                                : Theme.workspaceInactiveIconSize + 0.5

                            opacity: 
                                mouseArea.containsMouse
                                ? 1.0
                                : 0.0

                            source: "file://" + Quickshell.shellPath("assets/adventWorkspaceHover.svg")

                            Behavior on opacity {
                                NumberAnimation {
                                    duration: Theme.iconSwitchDuration
                                    easing.type: Easing.OutSine
                                }
                            }
                        }
                    }

                    // IconImage {
                    //         anchors.centerIn: parent

                    //         implicitSize: 
                    //             workspaceButton.isActive
                    //             ? mouseArea.containsMouse
                    //                 ? Theme.workspaceActiveIconSize + 0.5
                    //                 : Theme.workspaceActiveIconSize
                    //             : mouseArea.containsMouse
                    //                 ? Theme.workspaceInactiveIconSize + 0.5
                    //                 :Theme.workspaceInactiveIconSize

                    //         opacity: 
                    //             workspaceButton.isActive
                    //             ? 1.0
                    //             : workspaceButton.isOccupied
                    //                 ? 1.0
                    //                 : mouseArea.containsMouse
                    //                     ? 1.0
                    //                     : Theme.workspaceUnoccupiedOpacity

                    //         source: 
                    //             mouseArea.containsMouse
                    //             ? "file://" + Quickshell.shellPath("assets/adventWorkspaceHover.svg")
                    //             : workspaceButton.isActive
                    //                 ? "file://" + Quickshell.shellPath("assets/adventWorkspaceActive.svg")
                    //                 : "file://" + Quickshell.shellPath("assets/adventWorkspaceInactive.svg")
                    //     }

                    

                    // Mouse interaction
                    MouseArea {
                        id: mouseArea

                        hoverEnabled: true

                        anchors.fill: parent

                        cursorShape: Qt.PointingHandCursor

                        onClicked: workspaceRow.activateWorkspace(workspaceButton.workspaceId)
                    }
                }
            }
        }
    }
}
