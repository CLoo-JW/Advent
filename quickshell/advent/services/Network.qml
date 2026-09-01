// Date edited: 30/08/2026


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

    // Current transfer speeds in bytes per second
    property real downloadSpeed: 0
    property real uploadSpeed: 0

    // Previous byte counters
    property double previousRxBytes: -1
    property double previousTxBytes: -1

    // Previous measurement times
    property double previousRxTime: 0
    property double previousTxTime: 0

    // Download speed
    Process {
        id: rxCheck

        command: [
            "cat",
            "/sys/class/net/" + root.networkName + "/statistics/rx_bytes"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                const currentBytes = Number(text.trim());
                const currentTime = Date.now();

                if ((root.previousRxBytes >= 0) && (root.previousRxTime > 0)) {
                    const seconds = (currentTime - root.previousRxTime) / 1000;

                    root.downloadSpeed = (currentBytes - root.previousRxBytes) / seconds;
                }

                root.previousRxBytes = currentBytes;
                root.previousRxTime = currentTime;
            }
        }
    }

    // Upload speed
    Process {
        id: txCheck

        command: [
            "cat",
            "/sys/class/net/" + root.networkName + "/statistics/tx_bytes"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                const currentBytes = Number(text.trim());
                const currentTime = Date.now();

                if ((root.previousTxBytes >= 0) && (root.previousTxTime > 0)) {
                    const seconds = (currentTime - root.previousTxTime) / 1000;

                    root.uploadSpeed = (currentBytes - root.previousTxBytes) / seconds;
                }

                root.previousTxBytes = currentBytes;
                root.previousTxTime = currentTime;
            }
        }
    }

    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true

        onTriggered: {
            if (root.networkName === "Disconnected") {
                return;
            }
                
            if (!rxCheck.running) {
                rxCheck.running = true;
            }

            if (!txCheck.running) {
                txCheck.running = true;
            }                
        }
    }

    function formatSpeed(bytesPerSecond) {
        if (bytesPerSecond >= 1000000) {
            return (bytesPerSecond / 1000000).toFixed(0) + " MB/s";
        }

        if (bytesPerSecond >= 1000) {
            return (bytesPerSecond / 1000).toFixed(0) + " KB/s";
        }

        return Math.round(bytesPerSecond) + " B/s";
    }

    readonly property string downloadSpeedText: formatSpeed(downloadSpeed)

    readonly property string uploadSpeedText: formatSpeed(uploadSpeed)

    // Internet connectivity reported by NetworkManager
    property string internetState: "unknown"

    readonly property bool hasInternet: internetState === "full"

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