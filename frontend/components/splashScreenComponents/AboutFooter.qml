import QtQuick

Column
{
    width: parent.width
    spacing: 20
    MenuColumn
    {
        id: menuColumn
    }
    Rectangle
    {
        width: parent.width
        height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }
    Column
    {
        width: parent.width
        spacing: 5

        Text
        {
            text: "Created by Zero"
            font.pixelSize: 22
            font.family: ThaleahFat.fat
            color: Qt.rgba(1, 1, 1, 0.75)
        }
        Row
        {
            spacing: 0
            Text
            {
                id: footerText
                text: "For a better tomorrow. "
                font.pixelSize: 22
                font.family: ThaleahFat.fat
                color: Qt.rgba(1, 1, 1, 0.50)
            }
            PixelSprite
            {
                pixelSize: 2
                firstPixelColor: "#8A2BE2"
                anchors.verticalCenter: footerText.verticalCenter
                pattern:
                    [
                    "0000001111000000011111000000",
                    "0000011111100000111111100000",
                    "0000111111110001111111110000",
                    "0001111111111011111111111000",
                    "0001111111111111111111111000",
                    "0001111111111111111111111000",
                    "0000111111111111111111110000",
                    "0000011111111111111111100000",
                    "0000001111111111111111000000",
                    "0000000111111111111110000000",
                    "0000000011111111111100000000",
                    "0000000001111111111000000000",
                    "0000000000111111110000000000",
                    "0000000000011111100000000000",
                    "0000000000001111000000000000",
                    "0000000000000110000000000000"
                ]
            }
        }
    }
}
