import QtQuick
import QtQuick.Controls
import AsyncLogFlow 1.0

Item
{
    id: main

    property string title: ""
    property string placeholder: ""
    property int maxValue: 1
    property int minValue: 1

    property alias text: input.text
    property alias acceptableInput: input.acceptableInput

    signal edited()

    implicitWidth: frame.width
    implicitHeight: frame.height

    width: implicitWidth
    height: implicitHeight

    PixelFigure
    {
        id: frame
        width: mainRow.width + 15
        height: mainRow.height + 10
        pixelColor: "#000FFF"
        pixelSize: 2
        Rectangle
        {
            anchors.fill: parent
            anchors.margins: 2
            color: "#000FFF"
        }

        Row
        {
            id: mainRow
            spacing: 10
            anchors.centerIn: parent
            Text
            {
                text: main.title
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                color: "white"
                anchors.verticalCenter: parent.verticalCenter
            }
            TextField
            {
                id: input
                width: 80
                height: 40
                placeholderText: main.placeholder
                placeholderTextColor: "gray"
                font.pixelSize: 22
                font.bold: true
                font.family:  ThaleahFat.fat
                leftPadding: 10
                color: "black"
                anchors.verticalCenter: parent.verticalCenter
                background: Rectangle{radius: 7}
                inputMethodHints: Qt.ImhDigitsOnly
                validator: IntValidator
                {
                    bottom: main.minValue
                    top: main.maxValue
                }
                onTextEdited: main.edited()
            }
        }
    }
}

