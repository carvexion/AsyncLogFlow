import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main

    implicitWidth: contentRow.implicitWidth
    implicitHeight: contentRow.implicitHeight

    function formatTime(ms)
    {
        const sec = Math.floor(ms / 1000)
        const h = Math.floor(sec / 3600)
        const m = Math.floor((sec % 3600) / 60)
        const s = sec % 60
        return [h,m,s].map(n => String(n).padStart(2, "0")).join(":")
    }

    Row
    {
        id: contentRow
        spacing: 10
        PixelSprite
        {
            anchors.verticalCenter: parent.verticalCenter
            pixelSize: 2
            firstPixelColor: "#9370DB"
            pattern:
                [
                "00000000000000",
                "00001111110000",
                "00111011011100",
                "00110000001100",
                "01100010000110",
                "01000010000010",
                "11000010000011",
                "11000011110011",
                "01000000000010",
                "01100000000110",
                "00110000001100",
                "00111011011100",
                "00001111110000",
                "00000000000000"
            ]
        }

        Text
        {
            text: "ELAPSED: " + formatTime(appController.elapsedMs)
            font.family: JetBrainsMono.italic
            font.pixelSize: 12
            color: "#7FFFD4"
            anchors.verticalCenter: parent.verticalCenter
        }

        PixelButton
        {
            implicitWidth: buttonRow.implicitWidth + 20
            implicitHeight: buttonRow.implicitHeight + 22
            pixelSize: 2
            pixelColor: "#8A2BE2"

            Row
            {
                id: buttonRow
                anchors.centerIn: parent
                spacing: 10
                PixelSprite
                {
                    pixelSize: 2
                    firstPixelColor: "#8A2BE2"
                    pattern:
                        [
                        "1000001",
                        "0100010",
                        "0010100",
                        "0001000",
                        "0010100",
                        "0100010",
                        "1000001",
                    ]
                }
                Text
                {
                    text: "CANCEL"
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 12
                    color: "white"
                }
            }
            onClicked: appController.cancelParsing()
        }
    }
}
