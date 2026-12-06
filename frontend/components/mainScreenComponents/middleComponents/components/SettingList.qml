import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import AsyncLogFlow 1.0


Item
{
    id: main

    signal backClicked()

    ColumnLayout
    {
        anchors.fill: parent
        anchors.topMargin: 20
        anchors.leftMargin: 10
        spacing: 5

        Text
        {
            text: "Setting"
            font.family: ThaleahFat.fat
            font.pixelSize: 30
            color: "white"
            Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
            Layout.bottomMargin: 1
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
            spacing: 10
            Text
            {
                text: "GO BACK TO THE SPLASH SCREEN "
                color: "white"
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                anchors.verticalCenter: parent.verticalCenter
            }
            PixelSprite
            {
                id: pointer
                firstPixelColor: "white"
                pixelSize: 3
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
                transform: Scale
                {
                    origin.x: pointer.width / 2
                    origin.y: pointer.height / 2
                    xScale:  1
                    yScale: -1
                }
            }
            PixelFigure
            {
                pixelSize: 2
                pixelColor: "#8A2BE2"
                width: 60
                height: 40
                fillEnabled: true
                fillColor: "#8A2BE2"
                scale: backArea.pressed ? 0.9 : backArea.containsMouse ? 1.15 : 1.0
                Behavior on scale {NumberAnimation{ duration: backArea.pressed ? 100 : 150; easing.type: Easing.OutCubic}}

                Text
                {
                    text: "BACK"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 22
                    color: "white"
                    anchors.centerIn: parent
                }

                MouseArea
                {
                    id: backArea
                    anchors.fill: parent
                    hoverEnabled: true
                    Component.onCompleted: CursorSetting.applyHoverCursor(backArea)
                    onClicked: main.backClicked()
                }
            }
        }

        Item{Layout.fillWidth: true}


        ColumnLayout
        {
            Layout.fillWidth: true
            Layout.rightMargin: 10
            spacing: 5

            Row
            {
                spacing: 1
                Text
                {
                    text: "You can save your most usualy path here"
                    color: "white"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 22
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
                            pixelSize: 3
                            fillEnabled: true
                            fillColor: "white"
                            pixelColor: "#000000"
                        }
                    }
                }
                PixelFigure
                {
                    Layout.preferredWidth: 60
                    Layout.preferredHeight: 40
                    pixelSize: 2
                    pixelColor: "green"
                    fillEnabled: true
                    fillColor: "green"
                    scale: saveArea.pressed ? 0.9 : saveArea.containsMouse ? 1.15 : 1.0
                    Behavior on scale {NumberAnimation{ duration: saveArea.pressed ? 100 : 150; easing.type: Easing.OutCubic}}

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
                PixelFigure
                {
                    Layout.preferredWidth: 60
                    Layout.preferredHeight: 40
                    pixelSize: 2
                    pixelColor: "red"
                    fillEnabled: true
                    fillColor: "red"
                    scale: resetArea.pressed ? 0.9 : resetArea.containsMouse ? 1.15 : 1.0
                    Behavior on scale {NumberAnimation{ duration: resetArea.pressed ? 100 : 150; easing.type: Easing.OutCubic}}


                    Text
                    {
                        anchors.centerIn: parent
                        text: "Reset"
                        font.family: ThaleahFat.fat
                        font.pixelSize: 22
                        color: "white"
                    }

                    MouseArea
                    {
                        id: resetArea
                        anchors.fill: parent
                        hoverEnabled: true
                        Component.onCompleted: CursorSetting.applyHoverCursor(resetArea)
                        onClicked: appController.resetDefaultPath()
                    }
                }
            }
        }
    }
}


