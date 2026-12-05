import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: 350
    implicitHeight: 50

    TextField
    {
        id: input
        anchors.fill: parent
        leftPadding: 30
        rightPadding: 10
        color: "white"
        font.pixelSize: 16
        font.family: JetBrainsMono.italic
        placeholderText: "Search messages..."
        placeholderTextColor: "#6495ED"
        onTextChanged: searchTimer.restart()

        Image
        {
            id: magnifierIcon
            width: 16
            height: 16
            source: "qrc:/qt/qml/AsyncLogFlow/resources/icons/listIcons/magnifier.png"
            smooth: true
            anchors.left: parent.left
            anchors.leftMargin: 8
            anchors.verticalCenter: parent.verticalCenter
        }

        ColorOverlay
        {
            anchors.fill: magnifierIcon
            source: magnifierIcon
            color: "#F0FFFF"
        }

        background: Item
        {
            PixelFigure
            {
                anchors.fill: parent
                pixelSize: 1
            }
        }
    }

    Timer
    {
        id: searchTimer
        repeat: false
        interval: 150
        onTriggered: appController.searchLogs(input.text)
    }
}
