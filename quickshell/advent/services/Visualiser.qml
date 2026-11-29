// Date edited: 02/09/2026

pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Io

Singleton {
    id: root

    // VISUALISER DATA
    readonly property int barCount: 9

    property var values: [
        0, 0, 0,
        0, 0, 0,
        0, 0, 0
    ]

    // Run CAVA only while the selected media is playing.
    readonly property bool active: Media.available && Media.playing


    function clear() {
        values = [
            0, 0, 0,
            0, 0, 0,
            0, 0, 0
        ];
    }

    // CAVA
    Process {
        id: cavaProcess

        running: root.active

        command: [
            "cava",
            "-p",
            "/home/chris/.config/cava/advent.conf"
        ]

        stdout: SplitParser {
            splitMarker: "\n"

            onRead: data => {
                const parts = data.split(";");
                const newValues = [];

                if (parts.length < root.barCount) {
                    return;
                }

                for (let i = 0; i < root.barCount; i++) {
                    newValues.push(Math.min(1, (parts[i] | 0) / 1000));
                }

                root.values = newValues;
            }
        }
    }

    onActiveChanged: {
        if (!active) {
            clear();
        }
    }
}