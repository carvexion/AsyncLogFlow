import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main

    property color pixelColor: "#1A1FA8"
    property int pixelSize: 3
    property bool fillEnabled: false
    property color fillColor: "#2A2FD0"

    property var pattern:
    [
        "00111",
        "02100",
        "11000",
        "10000",
        "10000"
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

    Rectangle
    {
        visible: main.fillEnabled
        color: main.fillColor
        anchors.fill: parent
        anchors.leftMargin: main.pixelSize
        anchors.rightMargin: main.pixelSize
        anchors.topMargin: main.pixelSize
        anchors.bottomMargin: main.pixelSize
    }

    Repeater
    {
        model: main.corners
        delegate: PixelSprite
        {
            id: sprite
            required property var modelData

            firstPixelColor: main.pixelColor
            secondPixelColor: "white"
            pixelSize: main.pixelSize
            pattern: main.pattern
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
        }
    }

    Rectangle
    {
        color: main.pixelColor
        height: main.pixelSize
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: main.cornerW
        anchors.rightMargin: main.cornerW
    }

    Rectangle
    {
        color: main.pixelColor
        height: main.pixelSize
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: main.cornerW
        anchors.rightMargin: main.cornerW
    }

    Rectangle
    {
        color: main.pixelColor
        width: main.pixelSize
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: main.cornerH
        anchors.bottomMargin: main.cornerH
    }

    Rectangle
    {
        color: main.pixelColor
        width: main.pixelSize
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: main.cornerH
        anchors.bottomMargin: main.cornerH
    }
}

