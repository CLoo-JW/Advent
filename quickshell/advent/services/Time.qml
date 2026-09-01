// Date edited: 28/08/2026


pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property string date: Qt.formatDateTime(clock.date, "dddd, d MMMM")
    readonly property string time: Qt.formatDateTime(clock.date, "h:mm AP")
    
    // Gets current time every minute
    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}