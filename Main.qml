import QtQuick
import QtQuick.Controls
import QtQuick.Shapes

//QtQuickControls.Style.name: "Fusion"

Window {
    width: 1024
    height: 768
    visible: true
    title: qsTr("Dialysis machine")



    Rectangle {
        id: mainrectid
        anchors.fill : parent
        color: "#E8E8E8"


         Trapshape{
            id: trapshapetop
            shapewidth: 220
            shapeheight: 130
            topTxt: "Treatment"
            middleTxt: "0.0"
            bottomTxt: "AK 18"
         }


         PressureBox {
             id: pressureLeft
             anchors.left: parent.left
             anchors.leftMargin: 30
             anchors.top: parent.top
             anchors.topMargin: 20



         }

         Bpm {
             id: bpmid
             anchors.top: pressureLeft.bottom
             anchors.left: mainrectid.left
             anchors.leftMargin: 30
             anchors.topMargin: 20

         }

         PressureBox {
             id: pressureRight
             anchors.right: parent.right
             anchors.top: parent.top
             anchors.topMargin: 20
             anchors.rightMargin: 20


             anchors.verticalCenter: parent.verticalCenter

             visible: true


         }


         Diascan {
            id: diascan
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.topMargin: 160
            anchors.rightMargin: 20


         }


         Row {
             id: buttonsrow
             spacing: 20
             anchors.centerIn: parent
             //anchors.verticalCenter: parent.verticalCenter



                      Qb {
                          id: qbid
                          //anchors.centerIn: parent
                          textLeft: "QB"
                          textRight: "mL/min "
                          mainText: "120"
                      }

                      Qb {
                          id: tmpid
                         // anchors.centerIn: parent
                          textLeft: "TMP"
                          textRight: "mmHg "
                          mainText: "102"
                      }

                      Qb {
                          id: noTextid
                         // anchors.centerIn: parent
                          textLeft: ""
                          textRight: "mL "
                          mainText: "0.0"
                      }

                      Qb {
                          id: accid
                          //anchors.centerIn: parent
                          textLeft: "ACC UFV"
                          textRight: "L "
                          mainText: "1.5"
                      }

                      Qb {
                          id: ufrateid
                         // anchors.centerIn: parent
                          textLeft: "UF Rate"
                          textRight: "L/h "
                          mainText: "120"
                      }


         }


         /*Image {
                      anchors.centerIn: parent
                      source:  "qrc:/images/blood.jpg"
         }*/


         Rectangle {
             width: parent.width
             anchors.left: parent.left
             anchors.leftMargin: 20
             anchors.right:  parent.right
             anchors.rightMargin: 10
             anchors.top: buttonsrow.bottom
             anchors.topMargin: 20

             color: "white";  radius: 10; border.color: "black"
            // visible: true



             LeftIcons {
             anchors.left: parent.left
             }





         }

         Footer {
             anchors.bottom: parent.bottom



         }

 }


}


