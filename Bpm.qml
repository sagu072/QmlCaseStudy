import QtQuick

Item {
    id: bpmonitor

    height: 60
    width: 200

    Rectangle {
        id: mainrect
       height: 60
       width: 200
       color: "silver"
       visible: true
       radius: 10
       border.color: "white"
       border.width: 5


       Rectangle {
           id: bprectid
           height: 60
           width:  70
           color: "dodgerblue"
           radius: 10

           Text {
              // anchors.fill: parent
               anchors.centerIn: parent
               color: "black"
               font.bold: true
               font.pixelSize: 22
               text: "BPM"
           }
       }


       Rectangle {
            height: 60
            width: 130
            anchors.left: bprectid.right

            radius: 5
            color: "white"
            border.width: 5
            border.color: "white"

           Item {
               id: clk
              // anchors.left: bprectid.right
               anchors.leftMargin: 20
               x: 5
               property alias timeText: timeLabel.text

               Text {
                   id: timeLabel
                   text: Qt.formatTime(new Date(), "hh:mm")
                   font.pixelSize: 12
                   font.bold: true
               }

               Timer {
                   interval: 1000; running: true; repeat: true
                   onTriggered: timeLabel.text = Qt.formatTime(new Date(), "hh:mm")
               }
           }



       Text {
           id: bptxtid
           anchors.centerIn: parent
           anchors.leftMargin: 2
           text: "120/80"
           font.bold: true
           font.pixelSize: 20
           color: "black"

       }

       Text {
            anchors.bottom: parent.bottom
            anchors.horizontalCenter: parent.horizontalCenter

           text: "mmHg"
       }

       Text {
           anchors.top: parent.top
           anchors.right: parent.right
           anchors.rightMargin: 10
           font.bold: true
           text: "❤️ 86"

       }
       }

    }

}
