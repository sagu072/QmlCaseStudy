import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

Popup {
    id: sanitizeid
    width: 800
    height: 250
    modal: true
    focus: true
    x: 150

    property int selectedIndex: -1

    property var buttonMessages: [
        "Heat menu",
        "Disinfection/Rinse menu",
        "Chemical menu",
        "Tools menu",
        "History details"
    ]


    Rectangle {
        anchors.fill: parent
        color: "lightgrey"
        //border.color: "#444"
       // border.width: 1
        radius: 10




        Column {
            // anchors.fill: parent
            // anchors.margins: 20
            spacing: 15

            Rectangle {
                width: 800
                color: "transparent"
                height: 30


                // 1️⃣ Dynamic Text Label
                Text {
                    id: infoText
                    font.pixelSize: 25
                    font.bold: true
                    text: sanitizeid.selectedIndex >= 0 ? sanitizeid.buttonMessages[sanitizeid.selectedIndex]: "Select an option"
                    horizontalAlignment: Text.AlignLeft

                    //anchors.horizontalCenter: parent.horizontalCenter
                    width: parent.width
                }

                Button {
                    text: "✖"  // You can use Unicode icon or Image
                    width: 40
                    height: 40
                    anchors.right: parent.right
                    anchors.rightMargin: 10

                    onClicked: sanitizeid.close()

                    background: Rectangle {
                        color: "gray"
                        border.color: "gray"
                        border.width: 1
                        radius: 10
                    }

                }

            }

            Row {
                //spacing: 12
                id: buttonrowid
                width: parent.width
                anchors.horizontalCenter: parent.horizontalCenter

                // Reusable button component using Repeater
                Repeater {
                    model: 5

                    delegate: Button {
                        width: 130
                        height: 70
                        text: ["Heat", "Rinse", "Chemical", "Tools", "History"][index]
                        font.pixelSize: 20

                        // Custom colors
                        background: Rectangle {
                            color: "dodgerblue" //sanitizeid.selectedIndex === index ? "#007ACC" : "#DDDDDD"
                            border.color: "black"
                            border.width: 2
                            radius: 10

                        }

                        onClicked: {

                            sanitizeid.selectedIndex = index
                            stack.currentIndex = index

                            // onClicked: selectedIndex = index
                        }
                    }
                }
            }
                // 3️⃣ Rest of your content below here
               /* Rectangle {
                    width: parent.width
                    height: 100
                    color: "#f0f0f0"
                    radius: 6

                    Text {
                        anchors.centerIn: parent
                        text: "More content goes here"
                        color: "#666"
                    }
                }*/

                // 4️⃣ Close button (optional)
               /* Button {
                    text: "Close"
                    onClicked: sanitizeid.close()
                    anchors.horizontalCenter: parent.horizontalCenter
                }*/



        StackLayout {
            id: stack
           // anchors.top: buttonrowid.bottom
            width: parent.width - 20
            height: 100
            currentIndex: 0  // Show the first child

            Item {
                Rectangle {
                    color: "lightblue"
                    anchors.fill: parent
                    Text {
                        anchors.centerIn: parent
                        text: "Heat "
                    }
                }
            }

            Item {

                Column {

                    spacing: 2
                    Rectangle {
                        width: stack.width; height: 50
                        color: "skyblue";  radius: 10; border.color: "white"; border.width: 2

                        Text { text: "Rinse"; font.bold: true; color: "black"; font.pointSize: 15
                            anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10}
                        Text { text: "start"; font.bold: true; color: "black"; font.pointSize: 15
                            anchors.verticalCenter: parent.verticalCenter; anchors.right: parent.right; anchors.rightMargin: 10}
                    }

                    Rectangle {
                        width: stack.width; height: 50
                        color: "lightblue";  radius: 10; border.color: "white"; border.width: 2

                        Text { text: "Drain"; font.bold: true; color: "black"; font.pointSize: 15
                            anchors.verticalCenter: parent.verticalCenter; anchors.left: parent.left; anchors.leftMargin: 10}
                        Text { text: "start"; font.bold: true; color: "black"; font.pointSize: 15
                            anchors.verticalCenter: parent.verticalCenter; anchors.right: parent.right; anchors.rightMargin: 10}
                    }


                }
            }

            Item {
                   Rectangle {
                       color: "lightcoral"
                       anchors.fill: parent
                       Text {
                           anchors.centerIn: parent
                           text: "Third Page"
                       }
                   }
               }

            Item {
                   Rectangle {
                       color: "lightcoral"
                       anchors.fill: parent
                       Text {
                           anchors.centerIn: parent
                           text: "Fourth Page"
                       }
                   }
               }

            Item {
                   Rectangle {
                       color: "lightcoral"
                       anchors.fill: parent
                       Text {
                           anchors.centerIn: parent
                           text: "Fifth Page"
                       }
                   }
               }
        }

}

    }
}

