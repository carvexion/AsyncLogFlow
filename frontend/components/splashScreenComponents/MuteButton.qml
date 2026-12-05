import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    width: 40
    height: 40

    property bool muted: false
    signal toggled()

    PixelSprite
    {
        anchors.centerIn: parent
        firstPixelColor:  main.muted ? "#6a6a8a" : "#8A2BE2"
        pattern: main.muted ? [
                                  "00010000",
                                  "00110001",
                                  "11110010",
                                  "11110100",
                                  "11110100",
                                  "11110010",
                                  "00110001",
                                  "00010000"
                              ] : [
                                  "00010000",
                                  "00110100",
                                  "11110010",
                                  "11110101",
                                  "11110101",
                                  "11110010",
                                  "00110100",
                                  "00010000"

                              ]
    }

    MouseArea
    {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        Component.onCompleted: CursorSetting.applyHoverCursor(mouseArea)
        onClicked: main.toggled()
    }
}
