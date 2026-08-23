// Date edited: 24/08/2026


import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import Quickshell.Hyprland

import qs.theme

RowLayout {
    id: root

    required property var screen
    required property var workspaceIds

    spacing: Theme.workspaceSpacing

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

            // set workspace icon
            IconImage {
                anchors.centerIn: parent

                implicitSize: 
                    workspaceButton.isActive
                    ? Theme.workspaceActiveIconSize
                    : Theme.workspaceInactiveIconSize

                opacity: 
                    workspaceButton.isActive
                    ? 1.0
                    : workspaceButton.isOccupied
                        ? 1.0
                        : mouseArea.containsMouse
                            ? 1.0
                            : Theme.workspaceUnoccupiedOpacity

                source: 
                    mouseArea.containsMouse
                    ? "file://" + Quickshell.shellPath("assets/adventWorkspaceHover.svg")
                    : workspaceButton.isActive
                        ? "file://" + Quickshell.shellPath("assets/adventWorkspaceActive.svg")
                        : "file://" + Quickshell.shellPath("assets/adventWorkspaceInactive.svg")
            }

            // Mouse interaction
            MouseArea {
                id: mouseArea

                hoverEnabled: true

                anchors.fill: parent

                cursorShape: Qt.PointingHandCursor

                onClicked: root.activateWorkspace(workspaceButton.workspaceId)
            }
        }
    }
}