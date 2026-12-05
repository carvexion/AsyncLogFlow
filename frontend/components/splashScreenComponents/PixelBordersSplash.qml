import QtQuick 2.15
import QtQuick.Layouts

Item
{
    anchors.fill: parent

    Item
    {
        anchors.fill: parent
        anchors.margins: 15

        PixelSprite
        {
            id: topLeft
            anchors.top: parent.top
            anchors.left: parent.left

            firstPixelColor: "#3030FF"
            secondPixelColor: "#00008B"

            pattern:
                [
                "211111111111111121",
                "100000000000000000",
                "10200000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "20000000000000000",
                "10000000000000000"
            ]
        }


        PixelSprite
        {
            id: topRight
            anchors.top: parent.top
            anchors.right: parent.right

            transform: Scale {
                xScale: -1
                yScale: 1
                origin.x: topRight.width / 2
                origin.y: topRight.height / 2
            }

            firstPixelColor: topLeft.firstPixelColor
            secondPixelColor: topLeft.secondPixelColor

            pattern: topLeft.pattern
        }

        PixelSprite
        {
            id: bottomLeft
            anchors.bottom: parent.bottom
            anchors.left: parent.left

            firstPixelColor: "#3030FF"
            secondPixelColor: "#00008B"

            transform: Scale
            {
                xScale: 1
                yScale: -1
                origin.x: bottomLeft.width / 2
                origin.y: bottomLeft.height / 2
            }

            pattern:
                [
                "211111111111111121",
                "100000000000000000",
                "10200000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "20000000000000000",
                "10000000000000000"
            ]
        }

        PixelSprite
        {
            id: bottomRight
            anchors.bottom: parent.bottom
            anchors.right: parent.right

            firstPixelColor: "#3030FF"
            secondPixelColor: "#00008B"

            transform: Scale
            {
                xScale: -1
                yScale: -1
                origin.x: bottomRight.width / 2
                origin.y: bottomRight.height / 2
            }

            pattern:
                [
                "211111111111111121",
                "100000000000000000",
                "10200000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "10000000000000000",
                "20000000000000000",
                "10000000000000000"
            ]
        }
    }
}
