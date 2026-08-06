import QtQuick
import QtQuick.Controls

ToolButton
{
    id: control

    width: 30
    height: 30

    hoverEnabled: true

    background: Rectangle
    {
        color: "transparent"
    }

    contentItem: Text
    {
        text: "✕"

        color: control.hovered ? "white" : "#9CA3AF"

        Behavior on color
        {
            ColorAnimation
            {
                duration: 150
            }
        }

        font.pixelSize: 20

        horizontalAlignment: Text.AlignHCenter

        verticalAlignment: Text.AlignVCenter
    }
}
