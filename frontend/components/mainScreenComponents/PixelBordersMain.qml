import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main

    anchors.fill: parent
    anchors.margins: 5

    property int pixelSize: 3

    property var cornerPattern: [
        "2111111121",
        "1000000000",
        "1020000000",
        "1001000000",
        "1000000000",
        "1000000000",
        "1000000000",
        "1000000000",
        "1000000000",
        "1000000000",
        "2000000000",
        "1000000000"
    ]


    PixelSprite
    {
        id: leftBorder
        anchors.top: parent.top
        anchors.left: parent.left

        pixelSize: main.pixelSize

        firstPixelColor: "#9370DB"
        secondPixelColor: "#0000CD"

        pattern: main.cornerPattern
    }


    PixelSprite
    {
        id: rightBorder
        anchors.top: parent.top
        anchors.right: parent.right

        pixelSize: main.pixelSize

        firstPixelColor: leftBorder.firstPixelColor
        secondPixelColor: leftBorder.secondPixelColor

        transform: Scale
        {
            xScale: -1
            yScale: 1
            origin.x: rightBorder.width / 2
            origin.y: rightBorder.height / 2
        }

        pattern: main.cornerPattern
    }
}
