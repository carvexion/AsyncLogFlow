import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: contentColumn.implicitWidth + 20
    implicitHeight: contentColumn.implicitHeight + 10

    PixelFigure
    {
        id: mainFigure
        anchors.fill: parent
        pixelSize: 2
        pixelColor: "#000FFF"
        fillEnabled: true

        Column
        {
            id: contentColumn
            spacing: 5
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
            Row
            {
                spacing: 5
                Item
                {
                    width: 10
                    height: 25
                    Rectangle
                    {
                        anchors.centerIn: parent
                        width: 10
                        height: 10
                        color: "red"
                        radius: 100
                    }
                }
                Text
                {
                    text: "PROCESSING TIME"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 25
                    color: "white"
                }

                Text
                {
                    text: "00:02.458"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 25
                    color: "green"
                }
            }

            Row
            {
                spacing: 5
                Item
                {
                    width: 10
                    height: 25
                    Rectangle
                    {
                        anchors.centerIn: parent
                        width: 10
                        height: 10
                        color: "red"
                        radius: 100
                    }
                }
                Text
                {
                    text: "LAST ACTION"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 25
                    color: "white"
                }
                Text
                {
                    text: "PARSING"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 25
                    color: "green"
                }
            }
        }
    }
}
