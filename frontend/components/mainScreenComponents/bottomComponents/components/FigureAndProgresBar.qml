import QtQuick
import QtQuick.Layouts
import AsyncLogFlow 1.0

Item
{
    id: main

    implicitWidth: layoutContainer.implicitWidth
    implicitHeight: layoutContainer.implicitHeight

    property real progress: appController.progress / 100
    property bool showParsing: false

    RowLayout
    {
        id: layoutContainer
        anchors.verticalCenter: parent.verticalCenter
        spacing: 10
        Behavior on opacity {NumberAnimation {duration: 150}}

        PixelSprite
        {
            Layout.alignment: Qt.AlignVCenter
            pixelSize: 2
            firstPixelColor: "#000FFF"
            secondPixelColor: "#9370DB"
            thirdPixelColor: "#800080"
            fourthPixelColor: "#6A5ACD"
            pattern:
            [
              "00000011000000",
              "00001111110000",
              "00111011011100",
              "00110000001100",
              "01100000000110",
              "01000000000010",
              "11100000000111",
              "11100000000111",
              "01000000000010",
              "01100000000110",
              "00110000001100",
              "00111011011100",
              "00001111110000",
              "00000011000000"
            ]



        }

        ColumnLayout
        {
            Layout.alignment: Qt.AlignVCenter
            Layout.fillWidth: false
            spacing: 5

            Text
            {
                id: parsingStatus
                text: main.showParsing ? "PARSING LOGS..." : "WAITING FOR LOGS..."
                font.pixelSize: 13
                font.family: JetBrainsMono.italic
                color: "#7FFFD4"
                elide: Text.ElideRight
            }


            PixelProgressBar
            {
                Layout.preferredWidth: 270
                Layout.preferredHeight: 15
                progress: main.progress
            }
        }

        Text
        {
            Layout.alignment: Qt.AlignBottom
            text: Math.round(main.progress * 100) + " %"
            font.pixelSize: 18
            font.family: JetBrainsMono.italic
            color: "white"
        }
    }

    Connections
    {
        target: appController
        function onProcessingChanged()
        {
            if(appController.processing)
            {
                hideTimer.stop()
                main.showParsing = true
            }
            else
            {
                hideTimer.restart()
            }
        }
    }

    Timer
    {
        id: hideTimer
        interval: 1200
        onTriggered: main.showParsing = false
    }
}
