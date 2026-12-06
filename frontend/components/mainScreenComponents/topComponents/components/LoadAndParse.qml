import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import AsyncLogFlow 1.0

Item
{
    id: main

    signal parseClicked()
    signal loadClicked()




    property var defaultLoadPattern:
        [
        "000001100000",
        "000001100000",
        "000001100000",
        "000001100000",
        "001001100100",
        "000101101000",
        "000011110000",
        "000001100000",
        "100000000001",
        "111111111111"
    ]
    property var paginationLoadPattern:
        [
        "111111110000",
        "100000101000",
        "100000100100",
        "100000100010",
        "100000111111",
        "100000000001",
        "100000000001",
        "100111111001",
        "100000000001",
        "100000000001",
        "100111111001",
        "100000000001",
        "100000000001",
        "111111111111"
    ]

    RowLayout
    {
        anchors.fill: parent
        spacing: 10

        PixelButton
        {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row
            {
                anchors.centerIn: parent
                spacing: 10
                z: 1

                PixelSprite
                {
                    id: loadIcon
                    pixelSize: 2
                    firstPixelColor: "white"
                    secondPixelColor: "white"
                    anchors.verticalCenter: parent.verticalCenter
                    pattern: (appController && appController.usePagination)
                             ? main.paginationLoadPattern
                             : main.defaultLoadPattern
                    scale: 0.8
                }

                Text
                {
                    text: "LOAD LOGS"
                    font.pixelSize: 22
                    font.family: ThaleahFat.fat
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            onClicked: main.loadClicked()
        }

        PixelButton
        {
            Layout.fillWidth: true
            Layout.fillHeight: true
            Row
            {
                anchors.centerIn: parent
                spacing: 20
                z: 1

                PixelSprite
                {
                    id: playIcon
                    firstPixelColor: "white"
                    pixelSize: 2
                    anchors.verticalCenter: parent.verticalCenter
                    pattern:
                        [
                        "1000000000",
                        "1100000000",
                        "1110000000",
                        "1111000000",
                        "1101100000",
                        "1100110000",
                        "1100011000",
                        "1100001100",
                        "1100000110",
                        "1100001100",
                        "1100011000",
                        "1100110000",
                        "1101100000",
                        "1111000000",
                        "1110000000",
                        "1100000000",
                        "1000000000"
                    ]
                    scale: 0.8
                }

                Text
                {
                    text: "PARSE"
                    font.pixelSize: 22
                    font.family: ThaleahFat.fat
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }

            onClicked: main.parseClicked()
        }
    }
}

