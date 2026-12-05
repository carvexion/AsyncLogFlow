import QtQuick 2.15
import QtQuick.Layouts
import AsyncLogFlow 1.0

Item {
    id: main

    implicitWidth: logoContent.width
    implicitHeight: logoContent.height

    scale: logoScale

    property int globalPixelSize: 4

    property real logoScale: 1.0

    Item
    {
        id: logoContent
        width: leftBracket.width + textColumn.width + rightBracket.width + 30
        height: Math.max(textColumn.height, leftBracket.height)

        PixelSprite
        {
            id: leftBracket
            anchors.verticalCenter: textColumn.verticalCenter
            anchors.left: parent.left

            firstPixelColor: "#3030FF"
            secondPixelColor: "#7B35FF"
            thirdPixelColor: "#BFA7FF"
            fourthPixelColor: "#17175C"

            pixelSize: main.globalPixelSize

            pattern: [
                "002222222211",
                "042222222211",
                "222214444400",
                "222200000000",
                "222200000000",
                "001200",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "0012400",
                "222240000000",
                "222240000000",
                "222210000000",
                "042222222222",
                "002222222222"
            ]
        }

        Column
        {
            id: textColumn
            anchors.left: leftBracket.right
            anchors.leftMargin: 15
            spacing: -50

            PixelText
            {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "ASYNC"
                faceColor: "white"
            }

            PixelText
            {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "LOGFLOW"
                faceColor: "#9370D8"
                faceColor2: "#6A3CFF"
                splitRatio: 0.5
                outlineColor: "#17175C"
                shadowColor: "#0B0B3A"
            }
        }

        PixelSprite
        {
            id: rightBracket
            anchors.left: textColumn.right
            anchors.leftMargin: 15
            anchors.verticalCenter: textColumn.verticalCenter

            pixelSize: main.globalPixelSize

            firstPixelColor: "#3030FF"
            secondPixelColor: "#7B35FF"
            thirdPixelColor: "#BFA7FF"
            fourthPixelColor: "#17175C"

            transform: Scale
            {
                xScale: -1
                origin.x: rightBracket.width / 2
            }

            pattern: [
                "002222222211",
                "042222222211",
                "222214444400",
                "222200000000",
                "222200000000",
                "001200",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "1111000",
                "0012400",
                "222240000000",
                "222240000000",
                "222210000000",
                "042222222222",
                "002222222222"
            ]
        }
    }
}


