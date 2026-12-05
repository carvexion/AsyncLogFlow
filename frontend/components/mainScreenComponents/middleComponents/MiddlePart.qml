import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import AsyncLogFlow 1.0

Item
{
    id: main

    signal openMenu()
    property var borderPattern:
    [
        "0011111",
        "0100000",
        "1002000"
    ]
    property int pixelSize: 3
    property color firstPixelColor: "#0000FF"
    property color secondPixelColor: "#0000CD"
    property color searchFieldColor: "#4169E1"
    property int searchFieldSize: 2
    property int lineSize: 1
    property var corners:
    [
        {x: "left", y: "top", flipX: false, flipY: false},
        {x: "right", y: "top", flipX: true, flipY: false},
        {x: "left", y: "bottom", flipX: false, flipY: true},
        {x: "right", y: "bottom", flipX: true, flipY: true}
    ]
    property var searchFieldPattern:
    [
        "0011111",
        "0100000",
        "1000000",
        "1000000"
    ]
    property int cornerW: borderPattern[0].length * pixelSize
    property int cornerH: borderPattern.length * pixelSize
    property int searchFieldCornerW: searchFieldPattern[0].length * searchFieldSize
    property int searchFieldCornerH: searchFieldPattern.length * searchFieldSize


    PixelRectangle
    {
        anchors.fill: parent
        pixelSize: 2
        pixelColor: "#000FFF"

        ColumnLayout
        {
            anchors.fill: parent
            anchors.margins: 10
            spacing: 10

            RowLayout
            {
                Layout.preferredHeight: 30
                Layout.fillHeight: false
                Layout.fillWidth: true
                spacing: 18

                SearchField
                {
                    id: searchField
                    Layout.alignment: Qt.AlignVCenter
                    Layout.preferredHeight: 30
                    Layout.fillWidth: true
                }

                Text
                {
                    text: "LEVEL"
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 18
                    color: "white"
                }

                CustomComboBox
                {
                    Layout.preferredWidth: 150
                    Layout.preferredHeight: 30
                    model: appController.availableLevels
                    Component.onCompleted:
                    {
                        const savedLevel = appController.proxyModel.levelFilter
                        const idx = appController.availableLevels.indexOf(savedLevel)
                        currentIndex = idx >= 0 ? idx : 0
                    }
                    onActivated: (index) =>
                    {
                        appController.setLevelFilter(appController.availableLevels[index])
                    }
                }

                Text
                {
                    text: "SOURCE"
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 18
                    color: "white"
                }

                CustomComboBox
                {
                    Layout.preferredWidth: 200
                    Layout.preferredHeight: 30
                    model: appController.availableSources
                }

                Parameters
                {
                   id: parameters
                   Layout.fillWidth: false
                   Layout.fillHeight: true
                   Layout.alignment: Qt.AlignVCenter
                   onClicked: main.openMenu()
                }
            }

            CustomListModel
            {
                Layout.fillWidth: true
                Layout.fillHeight: true
            }
        }
    }
}
