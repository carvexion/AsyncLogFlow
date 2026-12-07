import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import AsyncLogFlow 1.0

Item
{
    id: main

    implicitHeight: topElements.height

    RowLayout
    {
        id: topElements
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right

        anchors.topMargin: 1
        anchors.leftMargin: 50
        anchors.rightMargin: 50

        spacing: 15

        PixelSprite
        {
            pixelSize: 2

            firstPixelColor: "#483D8B"
            secondPixelColor: "#9999FF"
            thirdPixelColor: "#202080"

            pattern:
                [
                "001111111111111100",
                "010000000000000010",
                "100000000000000001",
                "100000000000000001",
                "100000000000000001",
                "102200222222222001",
                "100000000000000001",
                "100000000000000001",
                "100000000000000001",
                "102222222222222201",
                "100000000000000001",
                "100000000000000001",
                "100000000000000001",
                "102222222222022001",
                "100000000000000001",
                "100000000000000001",
                "100000000000000001",
                "010000000000000010",
                "001111111111111100"
            ]
        }

        Text
        {
            text: "Async Log Analyzer"
            font.family: ThaleahFat.fat
            color: "white"
            font.pixelSize: 22
            font.bold: true
            Layout.alignment: Qt.AlignVCenter
        }


        PixelSprite
        {
            id: status

            firstPixelColor: "#4169E1"
            pixelSize: 2

            pattern:
                [
                "001111111111111111111111111111111111111100",
                "010000000000000000000000000000000000000010",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "100000000000000000000000000000000000000001",
                "010000000000000000000000000000000000000010",
                "001111111111111111111111111111111111111100"
            ]


            Row
            {
                anchors.fill: parent
                anchors.margins: 10
                spacing: 10

                Rectangle
                {
                    height: 12
                    width: 12
                    radius: width / 2
                    color: "#00FF00"
                    anchors.verticalCenter: parent.verticalCenter
                }

                Text
                {
                    text: "IDLE"
                    color: "white"
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 18
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        Item
        {
            Layout.fillWidth: true
        }

        Row
        {
            spacing: 10

            PixelSprite
            {
                pixelSize: 2

                firstPixelColor: "#4169E1"

                pattern:
                    [
                    "0011111111111111100",
                    "0100000000000000010",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "0100000000000000010",
                    "0011111111111111100"
                ]

                Image
                {
                    id: image
                    anchors.centerIn: parent
                    source: "qrc:/qt/qml/AsyncLogFlow/resources/icons/setting.png"
                    smooth: true
                    width: 15
                    height: 15
                }

                ColorOverlay
                {
                    anchors.fill: image
                    source: image
                    color: "white"
                }
            }

            PixelSprite
            {
                pixelSize: 2
                firstPixelColor: "#4169E1"

                pattern:
                    [
                    "0011111111111111100",
                    "0100000000000000010",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "1000000000000000001",
                    "0100000000000000010",
                    "0011111111111111100"
                ]
            }
        }
    }
}
