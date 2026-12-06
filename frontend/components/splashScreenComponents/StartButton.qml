import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import QtMultimedia

PixelButtonSplash
{
    id: startButton

    RowLayout
    {
        id: startLayout
        anchors.fill: parent
        spacing: 5
        anchors.leftMargin: 40

        PixelSprite
        {
            id: startButtonSprite
            Layout.alignment: Qt.AlignVCenter
            firstPixelColor:  hovered ? "green" : "white"
            Behavior on firstPixelColor{ColorAnimation{duration: 150}}
            pattern:
                [
                "10000",
                "11000",
                "11100",
                "11110",
                "11111",
                "11110",
                "11100",
                "11000",
                "10000"
            ]
        }
        Text
        {
            text: "Start"
            font.family: ThaleahFat.fat
            font.pixelSize: 25
            Layout.alignment: Qt.AlignVCenter
            color: "white"
        }
    }
}




