import QtQuick
import QtQuick.Controls


Item {
    height: 100
    width:  180

    property alias textLeft: txtLeft.text
    property alias textRight: txtRight.text
    property alias mainText: mainTxt.text


    Rectangle {

        height: 100
        width:  180
        radius: 10

        gradient: Gradient {
                  GradientStop { position: 0.0; color: "dodgerblue" }
                  GradientStop { position: 0.3; color: "white" }
        }

        Row {
            width: parent.width
            height: 15
            spacing: 10

            Text {
                id: txtLeft
                text: "Left"
                font.bold: true
            }

            Rectangle {
                width: 1
                height: 1
               // anchors.horizontalStretch: true  // Not supported in Row (use Item in Layouts)
            }

            Text {
                id: txtRight
                text: "Right"
               // anchors.right: parent.right
                font.bold: true
            }


        }

        Text {
            id: mainTxt
            anchors.centerIn: parent
            text: "100"
            font.bold: true
            font.pixelSize: 30
            color: "black"

        }
    }

}
