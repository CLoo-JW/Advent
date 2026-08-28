// Date edited: 28/08/2026


pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Networking
import Quickshell.Io

Singleton {
    id: root

    // All network devices
    readonly property var devices: Networking.devices.values

    // Wi-Fi device
    readonly property var wifiDevice:
        devices.find(
            device => device.type === DeviceType.Wifi
        ) || null

    // Ethernet device
    readonly property var ethernetDevice:
        devices.find(
            device => device.type === DeviceType.Wired
        ) || null

    // Currently connected Wi-Fi network
    readonly property var wifiNetwork:
        wifiDevice
        ? wifiDevice.networks.values.find(
            network => network.connected
          ) || null
        : null

    // Currently connected Ethernet network
    readonly property var ethernetNetwork:
        ethernetDevice && ethernetDevice.hasLink
        ? ethernetDevice.network
        : null


    // Which connection is currently being used
    readonly property string connectionType:
        ethernetNetwork && ethernetNetwork.connected
        ? "ethernet"
        : wifiNetwork && wifiNetwork.connected
            ? "wifi"
            : "none"

    // Current network
    readonly property var currentNetwork:
        connectionType === "ethernet"
        ? ethernetNetwork
        : connectionType === "wifi"
            ? wifiNetwork
            : null

    // Current network name
    readonly property string networkName:
        currentNetwork
        ? currentNetwork.name
        : "Disconnected"

    // Internet connectivity reported by NetworkManager
    property string internetState: "unknown"

    readonly property bool hasInternet:
        internetState === "full"

    // Check NetworkManager's internet connectivity state
    Process {
        id: internetCheck

        command: [
            "nmcli",
            "-t",
            "-f",
            "CONNECTIVITY",
            "general"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                root.internetState = text.trim();
            }
        }
    }

    // Refresh internet state periodically
    Timer {
        interval: 5000
        repeat: true
        running: true
        triggeredOnStart: true

        onTriggered: {
            if (!internetCheck.running) {
                internetCheck.running = true;
            }   
        }
    }
}