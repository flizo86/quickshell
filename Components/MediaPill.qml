// Media Pill
// MP3 Player Control
// Placement: MediaDeck

import QtQuick
import Quickshell.Io
import Quickshell

Rectangle {
    width: clockText.contentWidth
    height: clockText.contentHeight 
    color: "#FFFFFF"

    radius: 6
        Text {
        id: clockText
        anchors.centerIn: parent
        font.pixelSize: 12
    }

    Process {
        id: dateProc
       command: ["date", "+%d %b %I:%M %p"]
        running: true

        stdout: StdioCollector {
            onStreamFinished: clockText.text = this.text
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: dateProc.running = true
    }
}