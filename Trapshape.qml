import QtQuick
import QtQuick.Controls
import QtQuick.Shapes


Item {
    anchors.horizontalCenter: parent.horizontalCenter

    property alias topTxt: topText.text
    property alias middleTxt: middleText.text
    property alias bottomTxt: bottomText.text

    property alias shapewidth: trapezoidShape.width
    property alias shapeheight: trapezoidShape.height

    Shape {
        id: trapezoidShape
        //width: 200
       // height: 150
        anchors.horizontalCenter: parent.horizontalCenter
        antialiasing: true

        ShapePath {
            strokeColor: "steelblue"
            fillColor: "lightblue"
            strokeWidth: 2

            fillGradient: LinearGradient {
                y1: 0; y2: trapezoidShape.height

                // Top color stop: a small blue section at the top
                // A gradient stop at position 0.1 creates a larger solid-color area
                // at the top.
                GradientStop { position: 0.0; color: "dodgerblue" }
                GradientStop { position: 0.1; color: "dodgerblue" }

                // Middle color stop: white
                GradientStop { position: 0.2; color: "white" }
                GradientStop { position: 0.8; color: "white" }

                // Bottom color stop: gray
                GradientStop { position: 1.0; color: "gray" }
            }
            startX: 0; startY: 0
            PathLine { x: trapezoidShape.width; y: 0 }
            PathLine { x: trapezoidShape.width -  (trapezoidShape.width/4); y: trapezoidShape.height }
            PathLine { x: (trapezoidShape.width/4); y: trapezoidShape.height }
            PathLine { x: 0; y: 0 } // Close the path

            }
        }


    Text {
            id: topText
            width: parent.width - 100 // Subtract margin for visual balance
            anchors {
                   top: trapezoidShape.top
                   horizontalCenter: trapezoidShape.horizontalCenter
               }
            font.bold: true
            color: "black"
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.WordWrap
               // Placeholder text. Replace with data from your backend.
            // text: "Treatment"
           }

    Text {
        id: middleText
        width: parent.width - 150
        anchors {
            verticalCenter: trapezoidShape.verticalCenter
            horizontalCenter: trapezoidShape.horizontalCenter
        }
        color: "black"
        font.bold: true
        font.pointSize: 25
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.WordWrap
        // Placeholder text. Replace with data from your backend.
       // text: "0.0"
    }

    Text {
        id: bottomText
        width: parent.width - 200
        anchors {
            bottom: trapezoidShape.bottom
            horizontalCenter: trapezoidShape.horizontalCenter
        }
        color: "black"
        horizontalAlignment: Text.AlignHCenter
        wrapMode: Text.WordWrap
        //text: "AK 98"
    }



}
