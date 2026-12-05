import QtQuick 2.15
import AsyncLogFlow 1.0

Column
{
    id: description
    spacing: 15

    Text
    {
        anchors.horizontalCenter: parent.horizontalCenter
        text: "Async Log Analyzer"
        font.pixelSize: 20
        font.family: PressStart2P.regular
        color: "white"
        renderType: Text.QtRendering
        antialiasing: false
    }
    Text
    {
        anchors.horizontalCenter: parent.horizontalCenter
        text: "Fast and flexible log analysis"
        font.pixelSize: 14
        font.family: PressStart2P.regular
        opacity: 0.65
        color: "white"
        renderType: Text.QtRendering
        antialiasing: false
    }
}
