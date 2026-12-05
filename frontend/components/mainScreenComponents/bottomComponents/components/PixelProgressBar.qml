import QtQuick
import QtQuick.Effects
import AsyncLogFlow 1.0

Item
{
    id: main

    property real progress: 0
    property int pixelSize: 1
    property color frameColor: "#4169E1"
    property color fillStartColor: "#2A1FD6"
    property color fillEndColor: "#7B5CFF"
    property color headColor: "#D9CCFF"
    property int headWidth: 28

    readonly property real clamped: Math.max(0, Math.min(1, progress))
    readonly property int inset: pixelSize + 2

    PixelFigure
    {
        anchors.fill: parent
        pixelColor: main.frameColor
        pixelSize: main.pixelSize
    }

    // заполнение (обрезается по рамке)
    Item
    {
        id: fillArea
        anchors.fill: parent
        anchors.margins: main.inset
        clip: true

        Rectangle
        {
            id: fill
            height: parent.height
            width: parent.width * main.clamped
            Behavior on width { NumberAnimation { duration: 120 } }

            gradient: Gradient
            {
                orientation: Gradient.Horizontal
                GradientStop { position: 0.0; color: main.fillStartColor }
                GradientStop { position: 1.0; color: main.fillEndColor }
            }

            // светлая голова в хвосте: проявляется из прозрачного в светлый
            Rectangle
            {
                anchors.right: parent.right
                height: parent.height
                width: Math.min(parent.width, main.headWidth)
                gradient: Gradient
                {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0.0; color: "#00D9CCFF" }   // прозрачный того же цвета
                    GradientStop { position: 1.0; color: main.headColor }
                }
            }
        }
    }

    // источник свечения: маленький светлый блок в самом конце заполнения
    Item
    {
        id: glowSource
        visible: main.clamped > 0.02 && main.clamped < 1
        width: Math.max(4, main.pixelSize * 3)
        height: fillArea.height
        x: fillArea.x + Math.max(0, fill.width - width)
        y: fillArea.y

        Rectangle { anchors.fill: parent; color: main.headColor }
    }

    MultiEffect
    {
        source: glowSource
        anchors.fill: glowSource
        visible: glowSource.visible
        shadowEnabled: true
        shadowColor: "#B9A6FF"
        shadowOpacity: 1.0
        shadowBlur: 1.0
        shadowScale: 1.0
        blurMax: 16
        shadowHorizontalOffset: 0
        shadowVerticalOffset: 0
    }
}