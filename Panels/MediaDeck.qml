// MediaDeck
// Placement: Top
// Hover to pop out
// Consist of MediaPill, ClockPill, ThemePill, BatteryPill

import QtQuick
import Quickshell
import "../Components"

PanelWindow {
    id: mediaDeck
    anchors {
        top: true
        right: true
        left: true
    }

    width: parent.width
    color: "transparent"

    implicitHeight: (panelHovered || cardContainer.animating) ? 300 : 4        
    exclusiveZone: 4

    property bool panelHovered: false

    Rectangle {
        width: parent.width
        height: 4
        anchors.top: parent.top
        color: "transparent"

        gradient: Gradient {
            orientation: Gradient.Horizontal

            // We define our layout variables here to keep the code clean and readable
            readonly property real cardGradient: cardContainer.width
            readonly property real leftEdge: ((parent.width / 2) - (cardGradient / 2)) / parent.width
            readonly property real rightEdge: ((parent.width / 2) + (cardGradient / 2)) / parent.width
            readonly property real blockGradient: (rightEdge - leftEdge) / 5

            // Block 1: Pastel Mint Green (Stretches from absolute left 0.0 to 1st card split)
            GradientStop { position: 0.0; color: "#a2d7b4" }
            GradientStop { position: leftEdge + (blockGradient * 1); color: "#a2d7b4" }

            // Block 2: Pastel Mustard Yellow
            GradientStop { position: leftEdge + (blockGradient * 1); color: "#f7ca4d" }
            GradientStop { position: leftEdge + (blockGradient * 2); color: "#f7ca4d" }

            // Block 3: Pastel Soft Pink
            GradientStop { position: leftEdge + (blockGradient * 2); color: "#f09bb0" }
            GradientStop { position: leftEdge + (blockGradient * 3); color: "#f09bb0" }

            // Block 4: Pastel Cerulean Blue
            GradientStop { position: leftEdge + (blockGradient * 3); color: "#59b3df" }
            GradientStop { position: leftEdge + (blockGradient * 4); color: "#59b3df" }

            // Block 5: Pastel Lavender Purple (Stretches from last card split to absolute right 1.0)
            GradientStop { position: leftEdge + (blockGradient * 4); color: "#ba90cc" }
            GradientStop { position: 1.0; color: "#ba90cc" }
        }
    }

    MouseArea {
        width: parent.width
        height: 4
        anchors.top: parent.top
        hoverEnabled: true
        onEntered: {
            collapseTimer.stop()
            mediaDeck.panelHovered = true
        }

        onExited: {
            var cardWidth = layoutRow.implicitWidth + 480;
            var cardLeftEdge = (parent.width / 2) - (cardWidth / 2);
            var cardRightEdge = cardLeftEdge + cardWidth;
            
            if (mouseX < cardLeftEdge || mouseX > cardRightEdge) {
                collapseTimer.start()
            }
        }
    }

    MouseArea {
        width: layoutRow.implicitWidth + 480
        height: mediaDeck.panelHovered ? 200 : 0
        x: (parent.width / 2) - (width / 2)
        anchors.top: parent.top
        hoverEnabled: mediaDeck.panelHovered
        onExited: collapseTimer.start()
    }

    Rectangle {
        id: cardContainer
        radius: 8

        property bool animating: false

        topLeftRadius: 0
        topRightRadius: 0
        bottomLeftRadius: 12
        bottomRightRadius: 12

        width: layoutRow.implicitWidth + 480
        height: layoutRow.implicitHeight + 200

        x: (parent.width / 2) - (width / 2)
        y: mediaDeck.panelHovered ? 0 : -height


        gradient: Gradient {
            // By default, gradients are vertical. We switch orientation to horizontal:
            orientation: Gradient.Horizontal

            // Block 1: Pastel Mint Green
            GradientStop { position: 0.0; color: "#a2d7b4" }
            GradientStop { position: 0.2; color: "#a2d7b4" }

            // Block 2: Pastel Mustard Yellow
            GradientStop { position: 0.2; color: "#f7ca4d" }
            GradientStop { position: 0.4; color: "#f7ca4d" }

            // Block 3: Pastel Soft Pink
            GradientStop { position: 0.4; color: "#f09bb0" }
            GradientStop { position: 0.6; color: "#f09bb0" }

            // Block 4: Pastel Cerulean Blue
            GradientStop { position: 0.6; color: "#59b3df" }
            GradientStop { position: 0.8; color: "#59b3df" }

            // Block 5: Pastel Lavender Purple
            GradientStop { position: 0.8; color: "#ba90cc" }
            GradientStop { position: 1.0; color: "#ba90cc" }
        }


        Behavior on y {
            NumberAnimation {
                duration: 400
                easing.type: Easing.OutQuad
                easing.amplitude: 1

                onRunningChanged: {
                    cardContainer.animating = running;
                }
            }
        }

        Behavior on height {
            NumberAnimation {
                duration: 400
                easing.type: Easing.OutQuad
                easing.amplitude: 10
            }
        }

        Canvas {
            id: leftLiquidCorner
            width: 20
            height: 20
            anchors.right: parent.left
            anchors.rightMargin: -1
            y: 4
            visible: cardContainer.y >= -20

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                ctx.fillStyle = "#a2d7b4";
                ctx.beginPath();
                ctx.moveTo(0, 0);
                ctx.lineTo(20, 0);
                ctx.lineTo(20, 20);
                ctx.lineTo(0, 0);

                ctx.arcTo(20, 20, 20, 20, 50);
a
                ctx.closePath();
                ctx.fill();
            }
        }

        Canvas {
            id: rightLiquidCorner
            width: 20
            height: 20
            anchors.left: parent.right
            anchors.leftMargin: -1
            y: -cardContainer.y 
            visible: cardContainer.y >= -20

            onPaint: {
                var ctx = getContext("2d");
                ctx.reset();
                ctx.fillStyle = "#ba90cc";
                ctx.beginPath();
                ctx.moveTo(0, 0);
                ctx.lineTo(0, 20);
                ctx.arcTo(0, 0, 21, 0, 20);
                ctx.closePath();
                ctx.fill();
            }
        }

        Row {
            id: layoutRow
            anchors.centerIn: parent
            spacing: 12

            ClockPill {}
            MediaPill {}
        }

    }
        Timer {
        id: collapseTimer
        interval: 500
        repeat: false
        onTriggered: {
            mediaDeck.panelHovered = false
        }
    }

    mask: Region {
        // Area A: The permanent full-width 4px touch strip
        Region { 
            width: mediaDeck.width 
            height: 4 
        }
        
        // Area B: The dynamic sliding card shape
        Region {
            x: cardContainer.x
            y: cardContainer.y < 0 ? 0 : cardContainer.y
            width: cardContainer.width
            height: cardContainer.height
        }
    }
}

