import QtQuick
import QtQuick.Controls

Item {

    Rectangle{
        visible: true
        height: 250
        width: 100
        color: "lightgray"
        radius: 10

    Column {
        id: imageColumn
        spacing: 20

       /* anchors {
            left: parent.left
            leftMargin: 20
            bottom: parent.bottom
            //verticalCenter: parent.verticalCenter
        }
*/
    property int iheight: 50
        property int iwidth: 50

        Image {
            source: "qrc:/images/triangle.png"
            width: 50
            height: 50
            fillMode: Image.PreserveAspectFit
        }

        Image {
            source: "qrc:/images/sanitize.jpg"
            width: 50
            height: 50
            fillMode: Image.PreserveAspectFit

            MouseArea {
                anchors.fill: parent
                onClicked: popup.open();
                cursorShape: Qt.PointingHandCursor
            }
        }

        Sanitize {
            id: popup
           // parent: ApplicationWindow.contentItem  // Important for correct positioning
        }

        Image {
            source: "qrc:/images/charts.png"
            width: 50
            height: 50
            fillMode: Image.PreserveAspectFit
        }

        }

    }

}
