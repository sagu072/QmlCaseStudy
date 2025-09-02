import QtQuick
import QtQuick.Controls

Item {

    id: rootPressureItem
    property int rectHeight: 120;
        height: rectHeight
        width: 200



    Row{

    Rectangle {
        id: rectleft
       // anchors.left: parent.left
        height: rectHeight
        width: 50
        visible: true
        color: "red"

    }

    Rectangle {
        id: rectmiddle
        //anchors.left: rectleft.right
        height: rectHeight
        width: 100
        visible: true
        color: "green"
    }

    Rectangle {
        id: rectright
        //anchors.left: rectmiddle.right
        height: rectHeight
        width: 50
        visible: true
        color: "red"
    }

    }

        Trapshape {
           anchors.horizontalCenter: parent.horizontalCenter

           // anchors.centerIn: parent
            shapewidth: 90
            shapeheight: 60
            topTxt: "Venous"
            middleTxt: "0.0"
            bottomTxt: "mmHg"
            //z: 1


        }


        Slider {
             id: volumeSlider
             anchors.bottom: parent.bottom
             //anchors.left: parent.left
            // anchors.right: parent.right
             anchors.horizontalCenter: parent.horizontalCenter
             anchors.bottomMargin: 5
             from: -10      // Minimum value
             to: 300       // Maximum value
             stepSize: 1    // Optional

             onValueChanged: {
                 console.log("Slider value:", value)
             }


         }


}
