import QtQuick
import AsyncLogFlow 1.0
import QtQuick.Effects

Item
{
    id: main

    property color pixelColor: "#000FFF"
    property color recColor: "#000080"
    property color secondPixelColor: "#ADD8E6"

    property int pixelSize: 2
    property int rectangleSize: 1
    property bool fillEnabled: false
    property color fillColor: "#000B35"

    property var pattern: [
        "011111",
        "100000",
        "100200",
        "100000",
        "100000",
        "100000"
    ]

    property var corners:
        [
        {x: "left", y: "top", flipX: false, flipY: false},
        {x: "right", y: "top", flipX: true, flipY: false},
        {x: "left", y: "bottom", flipX: false, flipY: true},
        {x: "right", y: "bottom", flipX: true, flipY: true}
    ]

    readonly property int cornerW: pattern[0].length * pixelSize
    readonly property int cornerH: pattern.length * pixelSize

    Item
    {
        id: frame
        anchors.fill: parent
        Repeater
        {
            model: main.corners
            delegate: Item
            {
                id: cornerWrap
                required property var modelData

                width: sprite.width
                height: sprite.height
                anchors.left: modelData.x === "left"
                              ? parent.left : undefined
                anchors.right: modelData.x === "right"
                               ? parent.right : undefined
                anchors.top: modelData.y === "top"
                             ? parent.top : undefined
                anchors.bottom: modelData.y === "bottom"
                                ? parent.bottom : undefined
                transform: Scale
                {
                    origin.x: sprite.width / 2
                    origin.y: sprite.height / 2
                    xScale: modelData.flipX ? -1 : 1
                    yScale: modelData.flipY ? -1 : 1
                }

                PixelSprite
                {
                    id: sprite
                    firstPixelColor: main.pixelColor
                    secondPixelColor: main.secondPixelColor
                    pixelSize: main.pixelSize
                    pattern: main.pattern
                }
            }
        }
    }

    MultiEffect
    {
        source: frame
        anchors.fill: frame
        shadowEnabled: true
        shadowBlur: 1.0
        shadowOpacity: 1.0
        shadowScale: 1.0
        blurMax: 16
        shadowHorizontalOffset: 0.0
        shadowVerticalOffset: 0.0
        shadowColor: "#8A2BE2"
    }

    Rectangle
    {
        color: main.recColor
        height: main.rectangleSize
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: main.cornerW
        anchors.rightMargin: main.cornerW
    }
    Rectangle
    {
        color: main.recColor
        height: main.rectangleSize
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: main.cornerW
        anchors.rightMargin: main.cornerW
    }
    Rectangle
    {
        color: main.recColor
        width: main.rectangleSize
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: main.cornerH
        anchors.bottomMargin: main.cornerH
    }
    Rectangle
    {
        color: main.recColor
        width: main.rectangleSize
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: main.cornerH
        anchors.bottomMargin: main.cornerH
    }

    Rectangle
    {
        id: fillRectangle
        visible: main.fillEnabled
        color: main.fillColor
        anchors.fill: parent
        anchors.margins: main.pixelSize
    }
}

