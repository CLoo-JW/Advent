// Date edited: 29/08/2026


pragma Singleton

import Quickshell
import Quickshell.Services.Notifications

Singleton {
    id: root

    readonly property var notifications: server.trackedNotifications

    readonly property int count: server.trackedNotifications.values.length

    readonly property bool hasNotifications: count > 0

    // Temp
    property bool muteNotifications: false

    NotificationServer {
        id: server

        // Keep notifications when Quickshell reloads
        keepOnReload: true

        onNotification: notification => {
            notification.tracked = true;
        }
    }

    function toggleNotifications() {
        muteNotifications = !muteNotifications
    }
}