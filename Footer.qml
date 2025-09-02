import QtQuick

Item {
    height: 60
    width:  parent.width
    property int imageheight: 50
    property int imagewidth: 55

    Row {
        spacing: 30

        Image { source: "qrc:/images/patient-4.png"; height: imageheight; width: imagewidth }
         Item { width: imagewidth; height: imagewidth}
        Image { source: "qrc:/images/functions.png"; height: imageheight; width: imagewidth }
        Image { source: "qrc:/images/disinfection.png"; height: imageheight; width: imagewidth}
         Item { width: imagewidth; height: imagewidth}
        Image { source: "qrc:/images/blood.jpg"; height: imageheight; width: imagewidth }
        Image { source: "qrc:/images/fluid.jpg"; height: imageheight; width: imagewidth }
         Item { width: imagewidth; height: imagewidth}
        Image { source: "qrc:/images/fluidBypass.png"; height: imageheight; width: imagewidth }
        Image { source: "qrc:/images/uf.png"; height: imageheight; width: imagewidth }
         Item { width: imagewidth; height: imagewidth}
        Image { source: "qrc:/images/records.png"; height: imageheight; width: imagewidth }

    }

}
