import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitHeight: logField.height

    property alias savedPath: logFieldPath.path

    FileDialog
    {
        id: fileDialog
        title: "Select log file"
        nameFilters:
        [
           "All supported (*.log *.json *.csv *.xml)",
           "Log files (*.log)",
           "JSON files (*.json)",
           "CSV files (*.csv)",
           "XML files (*.xml)"
        ]

        fileMode: FileDialog.OpenFile
        onAccepted:
           logFieldPath.path = appController.correctPath(selectedFile)
    }

    property var borderPattern:
    [
        "0011111",
        "0100000",
        "1002000"
    ]

    property int pixelSize: 3

    PixelRectangle
    {
           id: logField
           width: parent.width
           height: 75
           pixelSize: 2
           pixelColor: "#000FFF"
    }

       RowLayout
       {
           anchors.fill: parent
           anchors.rightMargin: 15
           anchors.leftMargin: 15
           spacing: 10

           Row
           {
               Layout.fillHeight: true
               spacing: 10

           Column
           {
               spacing: 3
               anchors.bottom: parent.bottom
               anchors.bottomMargin: 10
               Text
               {
                   text: "LOG FILE SOURCE"
                   font.family: JetBrainsMono.italic
                   font.pixelSize: 12
                   color: "white"
                }
                LogFieldPath
                {
                    id: logFieldPath
                    width: 450
                    height: 40
                }
           }

           BrowseButton
           {
               width: 120
               height: parent.height * 0.65
               anchors.bottom: parent.bottom
               anchors.bottomMargin: 10
               onClicked: fileDialog.open()
           }
           }

           Rectangle
           {
               Layout.fillHeight: true
               Layout.preferredWidth: 2.5
               color: "#00008B"
               radius: 12
           }

           Column
           {
               spacing: 1

               Text
               {
                   text: "FORMAT"
                   font.pixelSize: 12
                   font.family: JetBrainsMono.italic
                   color: "white"
               }

               CustomComboBox
               {
                 width: 200
                 height: 35
                 model: ["AUTO DETECT","JSON","CSV","XML","LOG"]
                 Component.onCompleted:
                 {
                      const idx = model.indexOf(appController.currentFormat)
                      currentIndex = idx >= 0 ? idx : 0
                 }
                 onActivated: (index) =>
                 {
                    appController.currentFormat = model[index]
                 }
               }
           }

           Rectangle
           {
               Layout.fillHeight: true
               Layout.margins: 5
               Layout.preferredWidth: 2.5
               color: "#00008B"
               radius: 12
           }

           LoadAndParse
           {
               Layout.fillWidth: true
               Layout.preferredHeight: 50
               onParseClicked: appController.startProcessing(logFieldPath.path)
               onLoadClicked: appController.usePagination
                      ? appController.loadLogsByPage()
                      : appController.loadLogs()
           }
       }
    }
