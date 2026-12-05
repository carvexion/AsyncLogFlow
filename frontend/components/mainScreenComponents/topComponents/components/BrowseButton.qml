import QtQuick
import QtQuick.Effects
import AsyncLogFlow 1.0

PixelButton
{
    id: main
    pixelColor: "#8A2BE2"

    Row
    {
        anchors.centerIn: parent
        spacing: 10
        z: 1

        PixelSprite
        {
            id: folderIcon
            pixelSize: 1
            firstPixelColor: "#9370DB"
            anchors.verticalCenter: parent.verticalCenter
            pattern:
                [
                "11111111100000000000000000000",
                "11111111110000000000000000000",
                "11111111110000000000000000000",
                "11111111111111111111111111100",
                "11111111111111111111111111100",
                "11111111111111111111111111110",
                "11111111111111111111111111111",
                "11111111111111111111111111111",
                "11111111111111111111111111111",
                "11111000000000000000000000010",
                "11111000000000000000000000010",
                "11110000000000000000000000100",
                "11100000000000000000000000100",
                "11100000000000000000000001000",
                "11000000000000000000000001000",
                "11000000000000000000000010000",
                "10000000000000000000000010000",
                "11111111111111111111111100000"
            ]
        }
        Text
        {
            anchors.verticalCenter: parent.verticalCenter
            font.pixelSize: 22
            font.family: ThaleahFat.fat
            color: "white"
            text: "BROWSE"
        }
    }
}
