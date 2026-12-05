import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: pixelContainer.width
    implicitHeight: pixelContainer.height
    scale: mouseArea.pressed ? 0.96 : mouseArea.containsMouse ? 1.0 : 1.025
    Behavior on scale{NumberAnimation{duration: 150; easing.type: Easing.OutQuad}}

    signal clicked()
    signal savedPath(string message)

    PixelFigure
    {
        id: pixelContainer
        width: sprite.width + 10
        height: sprite.height + 10
        pixelColor: "#1A1FA8"
        pixelSize: 2

        PixelSprite
        {
            id: sprite
            anchors.centerIn: parent
            pixelSize: 2
            firstPixelColor: "#E0FFFF"
            pattern:
            [
                "000000000000000",
                "000010000000000",
                "011111111111110",
                "000010000000000",
                "000000000010000",
                "011111111111110",
                "000000000010000",
                "000000100000000",
                "011111111111110",
                "000000100000000",
                "000000000000000"
            ]
        }
    }

    MouseArea
    {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        Component.onCompleted: CursorSetting.applyHoverCursor(mouseArea)
        onClicked: main.clicked()
    }
}
