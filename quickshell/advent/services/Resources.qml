// Date edited: 31/08/2026


pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Io

Singleton {
    id: root

    // CPU
    property int cpuUsage: 0
    property int cpuTemp: 0
    property double previousCpuTotal: 0
    property double previousCpuIdle: 0

    // GPU
    property real gpuUsage: 0
    property real gpuTemp: 0

    // RAM
    property real ramUsage: 0
    property double ramUsedBytes: 0
    property double ramTotalBytes: 0
    readonly property string ramUsedText: formatBytes(ramUsedBytes)
    readonly property string ramTotalText: formatBytes(ramTotalBytes)

    readonly property var preferredLabels: [
            "Tctl",
            "Tdie",
            "Package id 0",
            "CPU"
        ]

    // Get CPU usage
    Process {
        id: cpuCheck

        command: [
            "cat",
            "/proc/stat"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                // Gets the first CPU line which represents all CPU cores
                const line = text.split("\n").find(line => line.startsWith("cpu "));

                if (!line) {
                    return;
                }

                const values = line
                    .trim() // Removes outer white spaces
                    .split(/\s+/) // Splits by internal white spaces
                    .slice(1) // Remoces first item (cpu)
                    .map(Number); // Converts string into numbers

                // CPU time spent running normal user programs
                const user = values[0];
                
                // User processes running with adjusted priority
                const nice = values[1];

                // CPU time spent inside the Linux kernel
                const system = values[2];

                // CPU doing nothing
                const idle = values[3];

                // CPU waiting on I/O
                const iowait = values[4] || 0;

                // Hardware interrupt processing
                const irq = values[5] || 0;

                // Software interrupt processing
                const softirq = values[6] || 0;

                // CPU time taken by another virtual machine/hypervisor
                const steal = values[7] || 0;

                // Total time CPU does nothing
                const idleTotal = idle + iowait;

                // Total time of CPU in use
                const total = user + nice + system + idle + iowait + irq + softirq + steal;

                // Calculates out of the total time since last reading how long was spent idle or in use
                if (root.previousCpuTotal > 0) { 
                    const totalDifference = total - root.previousCpuTotal;

                    const idleTotalDifference = idleTotal - root.previousCpuIdle;

                    if (totalDifference > 0) {
                        root.cpuUsage = (((totalDifference - idleTotalDifference) / totalDifference) * 100).toFixed(0);
                    }
                }

                root.previousCpuTotal = total;
                
                root.previousCpuIdle = idleTotal;
            }
        }
    }

    // Get CPU temperature
    Process {
        id: cpuTempCheck

        command: [
            "sensors",
            "-j"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    // Chanegs JSON into JavaScript object
                    const data = JSON.parse(text);

                    const temperature = findCpuTemperature(data);

                    if (temperature !== null) {
                        root.cpuTemp = temperature;
                    }
                }
                catch (error) {
                    console.log("Failed to read CPU temperature:", error);
                }
            }
        }
    }

    // Get GPU usage and temperature (NVIDIA)
    Process {
        id: gpuCheck

        command: [
            "nvidia-smi",
            "--query-gpu=utilization.gpu,temperature.gpu",
            "--format=csv,noheader,nounits"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                const line = text.trim().split("\n")[0];

                if (!line) {
                    return;
                }

                const values = line.split(",");

                if (values.length < 2) {
                    return;
                }
                    
                root.gpuUsage = Number(values[0].trim());

                root.gpuTemp = Number(values[1].trim());
            }
        }
    }

    // Get RAM usage
    Process {
        id: ramCheck

        command: [
            "cat",
            "/proc/meminfo"
        ]

        stdout: StdioCollector {
            onStreamFinished: {
                const lines = text.split("\n");

                let totalKb = 0;

                let availableKb = 0;

                for (const line of lines) {
                    if (line.startsWith("MemTotal:")) {
                        totalKb = Number(line.match(/\d+/)[0]);
                    }
                    else if (line.startsWith("MemAvailable:")) {
                        availableKb = Number(line.match(/\d+/)[0]);
                    }
                }

                if (totalKb <= 0) {
                    return;
                }
                    
                const usedKb = totalKb - availableKb;

                root.ramTotalBytes = totalKb * 1024;

                root.ramUsedBytes = usedKb * 1024;

                root.ramUsage = (usedKb / totalKb) * 100;
            }
        }
    }

    // Statistics check interval
    Timer {
        interval: 1000
        repeat: true
        running: true
        triggeredOnStart: true

        onTriggered: {
            if (!cpuCheck.running) {
                cpuCheck.running = true;
            }
                
            if (!ramCheck.running) {
                ramCheck.running = true;
            }
                
            if (!gpuCheck.running) {
                gpuCheck.running = true;
            }   
        }
    }

    Timer {
        interval: 5000
        repeat: true
        running: true
        triggeredOnStart: true

        onTriggered: {
            if (!cpuTempCheck.running) {
                cpuTempCheck.running = true;
            } 
        }
    }


    // For RAM usage display
    function formatBytes(bytes) {
        return (bytes / 1073741824).toFixed(1) + " GB";
    }


    // For finding CPU temperature
    function findCpuTemperature(data) {
        // First look for common CPU temperature labels
        for (const chipName in data) {
            const chip = data[chipName];

            for (const label of root.preferredLabels) {
                if (!chip[label]) {
                    continue;
                }
                    
                const section = chip[label];

                for (const propertyName in section) {
                    if (propertyName.endsWith("_input")) {
                        const value = Number(section[propertyName]);

                        if (isFinite(value)) {
                            return value;
                        }
                    }
                }
            }
        }

        return null;
    }
}