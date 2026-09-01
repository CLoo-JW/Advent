// Date edited: 02/09/2026
// Needs to be reviewed

pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root


    // ---------------------------------------------------------
    // VISUALISER DATA
    // ---------------------------------------------------------

    readonly property int barCount: 9

    property var values: [
        0, 0, 0,
        0, 0, 0,
        0, 0, 0
    ]


    // Run CAVA only while the selected media is playing.
    readonly property bool active:
        Media.available
        && Media.playing


    function clear() {
        values = [
            0, 0, 0,
            0, 0, 0,
            0, 0, 0
        ];
    }


    // ---------------------------------------------------------
    // CAVA
    // ---------------------------------------------------------

    Process {
        id: cavaProcess

        running:
            root.active

        command: [
            "cava",
            "-p",
            "/home/chris/.config/cava/advent.conf"
        ]


        stdout: SplitParser {
            splitMarker: "\n"

            onRead: data => {
                const text =
                    data.trim();

                if (text === "")
                    return;


                const parts =
                    text.split(";");

                if (
                    parts.length
                    < root.barCount
                ) {
                    return;
                }


                const newValues = [];


                for (
                    let i = 0;
                    i < root.barCount;
                    i++
                ) {
                    const raw =
                        Number(parts[i]);

                    const normalized =
                        Math.max(
                            0,
                            Math.min(
                                1,
                                raw / 1000
                            )
                        );

                    newValues.push(
                        normalized
                    );
                }


                root.values =
                    newValues;
            }
        }
    }


    onActiveChanged: {
        if (!active)
            clear();
    }
}