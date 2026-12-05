import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    PixelSprite
    {
        anchors.left: parent.left
        anchors.top: parent.top
        firstPixelColor: "#9370DB"
        secondPixelColor: "#00008B"
        thirdPixelColor: "#9370DB"
        opacity: 0.75
        pixelSize: 3
        pattern:
        [   "211111121",
            "120000000",
            "100300000",
            "100000000",
            "100000000",
            "100000000",
            "100000000",
            "200000000",
            "100000000"
        ]
    }

    PixelSprite
    {
        id: rightBorder
        anchors.right: parent.right
        anchors.top: parent.top
        firstPixelColor: "#9370DB"
        secondPixelColor: "#00008B"
        thirdPixelColor: "#9370DB"
        opacity: 0.75
        pixelSize: 3
        pattern:
        [
            "211111121",
            "120000000",
            "100300000",
            "100000000",
            "100000000",
            "100000000",
            "100000000",
            "200000000",
            "100000000"
        ]

        transform: Scale
        {
            xScale: - 1
            yScale: 1
            origin.x: rightBorder.width / 2
            origin.y: rightBorder.width / 2
        }
    }

}
