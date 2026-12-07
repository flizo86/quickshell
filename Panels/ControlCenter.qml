// MediaDeck
// Placement: Top
// Hover to pop out
// Consist of MediaPill, ClockPill, ThemePill

import QtQuick
import Quickshell
import "../Components"

PanelWindow {
    anchors {
        right: true
        top: true
        bottom: true
    }

    implicitWidth: 30
    color: "transparent"

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter

        BatteryPill {}
    }
}