// Date edited: 28/08/2026


pragma Singleton

import QtQuick

import Quickshell
import Quickshell.Services.Pipewire

Singleton {
    id: root

    readonly property var output: Pipewire.defaultAudioSink

    readonly property double audioIncrement: 0.05

    readonly property bool outputAvailable:
        output !== null
        && output.ready
        && output.audio !== null

    readonly property real outputVolume:
        outputAvailable
        ? output.audio.volume
        : 0

    readonly property int outputPercent: Math.round(outputVolume * 100)

    readonly property bool outputHigh: outputVolume > 0.49

    readonly property bool outputZero: outputVolume == 0.00

    readonly property bool outputMuted:
        outputAvailable
        ? output.audio.muted
        : false


    readonly property var input: Pipewire.defaultAudioSource

    readonly property bool inputAvailable:
        input !== null
        && input.ready
        && input.audio !== null

    readonly property real inputVolume:
        inputAvailable
        ? input.audio.volume
        : 0

    readonly property int inputPercent: Math.round(inputVolume * 100)

    readonly property bool inputZero: inputVolume == 0.00

    readonly property bool inputMuted:
        inputAvailable
        ? input.audio.muted
        : false

    PwObjectTracker {
        objects: [root.output, root.input]
    }

    function toggleOutputMute() {
        if (!outputAvailable || outputZero) {
            return;
        }
            
        output.audio.muted = !output.audio.muted;
    }

    function setOutput(value) {
        if (!outputAvailable) {
            return;
        }

        output.audio.volume = Math.max(0, Math.min(1, value))
    }

    function increaseOutput() {
        setOutput(outputVolume + audioIncrement)
    }

    function decreaseOutput() {
        setOutput(outputVolume - audioIncrement)
    }

    function toggleInputMute() {
        if (!inputAvailable || inputZero) {
            return;
        }
            
        input.audio.muted = !input.audio.muted;
    }

    function setInput(value) {
        if (!inputAvailable) {
            return;
        }

        input.audio.volume = Math.max(0, Math.min(1, value))
    }

    function increaseInput() {
        setInput(inputVolume + audioIncrement)
    }

    function decreaseInput() {
        setInput(inputVolume - audioIncrement)
    }
}