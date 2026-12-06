import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import AsyncLogFlow 1.0


Item
{
    id: main

    ColumnLayout
    {
        anchors.fill: parent
        anchors.topMargin: 20
        anchors.leftMargin: 10
        spacing: 10

        Text
        {
            text: "Setting"
            font.family: ThaleahFat.fat
            font.pixelSize: 30
            color: "white"
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            Layout.bottomMargin: 20
        }



        Row
        {
            spacing: 10

            Text
            {
                text: "UI elements sound effect"
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                anchors.verticalCenter: parent.verticalCenter
            }

            CustomCheckBox
            {
                anchors.verticalCenter: parent.verticalCenter
                checked: appController.useElementsSound
                onClicked: appController.setElementsSoundStatus(!checked)
            }
        }

        Row
        {
            spacing: 10
            Text
            {
                text: "System notifications"
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                anchors.verticalCenter: parent.verticalCenter
            }
            CustomCheckBox
            {
                anchors.verticalCenter: parent.verticalCenter
                checked: appController.useNotification
                onClicked: appController.setNotificationStatus(!checked)
            }
        }

        Row
        {
            spacing: 10
            Text
            {
                text: "Notification sound"
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                anchors.verticalCenter: parent.verticalCenter
            }
            CustomCheckBox
            {
                anchors.verticalCenter: parent.verticalCenter
                checked: appController.useNotificationSounds
                onClicked: appController.setUseNotificationStatus(!checked)
            }
        }

        Row
        {
            spacing: 10
            Text
            {
                text: "Use pagination"
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                anchors.verticalCenter: parent.verticalCenter
            }
            CustomCheckBox
            {
                anchors.verticalCenter: parent.verticalCenter
                checked: appController.usePagination
                onClicked: appController.setPaginationStatus(!checked)
            }
        }


        Row
        {
            spacing: 1

            Text
            {
                text: "You can save your most usualy path here"
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25

            }

            PixelSprite
            {
                pixelSize: 3
                firstPixelColor: "white"
                pattern:
                    [
                    "000000100000",
                    "000000100000",
                    "000000100000",
                    "000000100000",
                    "000011111000",
                    "000001110000",
                    "000000100000"
                ]
            }
        }

        RowLayout
        {
            Layout.fillWidth: true
            Layout.rightMargin: 10
            spacing: 10

            TextField
            {
                id: textField
                Layout.fillWidth: true
                Layout.preferredHeight: 40
                leftPadding: 5
                placeholderText: "Input your path..."
                placeholderTextColor: "#808080"
                color: "black"
                font.pixelSize: 18
                font.family: JetBrainsMono.italic
                font.bold: true

                background: Item
                {
                    PixelFigure
                    {
                        anchors.fill: parent
                        pixelSize: 2
                        pixelColor: "#000000"
                    }

                    Rectangle
                    {
                        anchors.fill: parent
                        anchors.margins: 2
                        color: "white"
                    }
                }
            }

            PixelFigure
            {
                Layout.preferredWidth: 60
                Layout.preferredHeight: 40
                pixelSize: 2
                pixelColor: "#8A2BE2"
                scale: saveArea.pressed ? 0.96
                    : saveArea.containsMouse ? 1.025 : 1.0
                Behavior on scale {NumberAnimation{ duration: 150}}

                Rectangle
                {
                    anchors.fill: parent
                    color: "#8A2BE2"
                    anchors.margins: 2
                }

                Text
                {
                    anchors.centerIn: parent
                    text: "Save"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 22
                    color: "white"
                }

                MouseArea
                {
                    id: saveArea
                    anchors.fill: parent
                    hoverEnabled: true
                    Component.onCompleted: CursorSetting.applyHoverCursor(saveArea)
                    onClicked:
                    {
                        if(textField.text.length > 0)
                            appController.saveDefaultLogPath(textField.text)
                    }
                }
            }
        }

        Item
        {
            Layout.preferredHeight: 100
        }
    }
}


