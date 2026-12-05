import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Dialogs
import AsyncLogFlow 1.0

Item
{
    id: main
    signal clearClicked()

    FileDialog
    {
        id: saveDialog
        title: "Export CSV"
        fileMode: FileDialog.SaveFile
        nameFilters: ["CSV files (*.csv)"]
        defaultSuffix: "csv"
        onAccepted: appController.exportCsv(selectedFile)
    }

    RowLayout
    {
        anchors.fill: parent
        spacing: 10

        PixelButton
        {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row
            {
                id: exportFill
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10
                z: 1

                PixelSprite
                {
                    firstPixelColor: "white"
                    pixelSize: 2
                    pattern:
                        [
                        "0000110000",
                        "0001111000",
                        "0011111100",
                        "0000110000",
                        "0000110000",
                        "0000110000",
                        "0000110000",
                        "0000110000",
                        "1000110001",
                        "1000000001",
                        "1111111111"
                    ]
                }
                Text
                {
                    text: "EXPORT CSV"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 18
                    color: "#00BFFF"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            onClicked: saveDialog.open()
        }


        PixelButton
        {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row
            {
                anchors.left: parent.left
                anchors.leftMargin: 10
                anchors.verticalCenter: parent.verticalCenter
                spacing: 10
                z: 1

                PixelSprite
                {
                    firstPixelColor: "#8A2BE2"
                    pixelSize: 2
                    pattern:
                        [
                        "0001111000",
                        "1111111111",
                        "0000000000",
                        "0111111110",
                        "0111111110",
                        "0111111110",
                        "0111111110",
                        "0111111110",
                        "0111111110",
                        "0011111100"
                    ]
                }
                Text
                {
                    text: "CLEAR LOGS"
                    font.pixelSize: 18
                    font.family: ThaleahFat.fat
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
            onClicked: main.clearClicked()
        }
    }
}


