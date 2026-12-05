import QtQuick
import QtQuick.Controls
import AsyncLogFlow 1.0


Item
{
    id: main
    property string borderColor: "#000FFF"
    Component.onCompleted: path = appController.defaultLogPath

    Connections
    {
        target: appController
        function onDefaultLogPathChanged() {main.path = appController.defaultLogPath}
    }

    property alias path: input.text

    TextField
    {
        id: input
        anchors.fill: parent
        verticalAlignment: Text.AlignVCenter
        leftPadding: 30
        rightPadding: 10
        color: "white"
        placeholderText: "Enter path..."
        placeholderTextColor: "gray"
        font.pixelSize: 16
        font.family: JetBrainsMono.italic
        selectByMouse: true
        background: Item{}

        PixelSprite
        {
            id: logIcon
            pixelSize: 1
            firstPixelColor: "white"
            secondPixelColor: "#4169E1"
            anchors.left: parent.left
            anchors.leftMargin: 10
            anchors.verticalCenter: parent.verticalCenter
            pattern:
            [
                "111111111110000",
                "100000000101000",
                "100000000100100",
                "100000000100010",
                "100000000111111",
                "100000000000001",
                "100000000000001",
                "100000000000001",
                "100000000000001",
                "100022222220001",
                "100000000000001",
                "100000000000001",
                "100022222220001",
                "100000000000001",
                "100000000000001",
                "100000000000001",
                "100000000000001",
                "100000000000001",
                "11111111111111",
            ]
        }
    }

    PixelFigure
    {
        anchors.fill: parent
        pixelSize: 1
        pixelColor: main.borderColor
    }
}
