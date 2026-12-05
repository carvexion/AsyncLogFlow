import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main

    property string text: ""
    property real pixelSize: 150
    property var fontFamily: ThaleahFat.fat

    property color faceColor: "white"
    property color faceColor2: faceColor
    property real splitRatio: 0

    property color outlineColor: "#17175C"
    property color shadowColor: "#0B0B3A"
    property int outline: 4
    property int shadowX: 4
    property int shadowY: 6

    readonly property var ring: [[-1,-1],[0,1],[1,-1],[-1,0],[1,0],[-1,1],[0,1],[1,1]]
    readonly property var filled: [[0,0],[-1,-1],[0,-1],[1,-1],[-1,0],[1,0],[-1,1],[0,1],[1,1]]

    implicitWidth: face.implicitWidth + outline * 2 + shadowX
    implicitHeight: face.implicitHeight + outline * 2 + shadowY

    component Glyphs: Text
    {
        text: main.text
        font.pixelSize: main.pixelSize
        font.family: main.fontFamily
        renderType: Text.NativeRendering
    }

    Repeater
    {
        model: main.filled

        Glyphs
        {
            color: main.shadowColor
            x: main.outline + main.shadowX + modelData[0] * main.outline
            y: main.outline + main.shadowY + modelData[1] * main.outline
        }
    }

    Repeater
    {
        model: main.ring

        Glyphs
        {
            color: main.outlineColor
            x: main.outline + modelData[0] * main.outline
            y: main.outline + modelData[1] * main.outline
        }
    }

    Glyphs
    {
        id: face
        color: main.faceColor
        x: main.outline
        y: main.outline
    }

    Item
    {
        visible: main.splitRatio > 0
        x: main.outline
        y: main.outline + face.height * main.splitRatio
        width: face.width
        height: face.height * (1 - main.splitRatio)
        clip: true

        Glyphs
        {
            y: -parent.y + main.outline
            color: main.faceColor2
        }
    }
}
