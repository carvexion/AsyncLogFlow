import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: mainColumn.implicitWidth + 20
    implicitHeight: mainColumn.implicitHeight + 20
    visible: popup.opacity > 0

    property bool isOpened: false
    Component.onCompleted: CursorSetting.applyBaseCursor(main)

    PixelFigure
    {
        id: popup
        anchors.fill: parent
        pixelColor: "#9370DB"
        pixelSize: 1
        opacity: 0.0
        scale: 0.9
        fillEnabled: true
        fillColor: "#1A1A1A"

        PixelFigure
        {
            width: exitIcon.implicitWidth + 15
            height: exitIcon.implicitHeight + 15
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.topMargin: 10
            anchors.rightMargin: 10
            pixelColor: "white"
            pixelSize: 2
            z: 1
            PixelSprite
            {
                id: exitIcon
                pixelSize: 2
                firstPixelColor: "red"
                anchors.centerIn: parent
                pattern:
                    [
                    "1000001",
                    "0100010",
                    "0010100",
                    "0001000",
                    "0010100",
                    "0100010",
                    "1000001"
                ]
            }
            MouseArea
            {
                id: exitArea
                anchors.fill: parent
                hoverEnabled: true
                Component.onCompleted: CursorSetting.applyHoverCursor(exitArea)
                onClicked: main.isOpened = false
            }
        }

        states:
            [
            State
            {
                name: "visibleStates"
                when: main.isOpened
                PropertyChanges{target: popup; opacity: 1.0; scale: 1.0}
            }
        ]

        transitions:
            [
            Transition
            {
                from: ""; to: "visibleState"
                ParallelAnimation
                {
                    NumberAnimation
                    {
                        target: popup; properties: "opacity"
                        duration: 150; easing.type: Easing.OutCubic
                    }
                    NumberAnimation
                    {
                        target: popup; properties: "scale"
                        duration: 150; easing.type: Easing.OutCubic
                    }
                }
            },
            Transition
            {
                from: "visibleState"; to: ""
                ParallelAnimation
                {
                    NumberAnimation
                    {
                        target: popup; properties: "opacity"
                        duration: 100; easing.type: Easing.InOutQuad
                    }
                    NumberAnimation
                    {
                        target: popup; properties: "scale"
                        duration: 80; easing.type: Easing.InOutCubic
                    }
                }
            }
        ]

        Rectangle
        {
            anchors.fill: parent
            anchors.margins: 5
            color: "#1E1E1E"
            z: 0
        }

        ColumnLayout
        {
            id: mainColumn
            anchors.fill: parent
            spacing: 50

            Row
            {
                Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                Layout.topMargin: 30
                spacing: 10
                Text
                {
                    text: "Choose the options"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 30
                    color: "white"
                }
                PixelSprite
                {
                    pixelSize: 3
                    firstPixelColor: "white"
                    pattern:
                        [
                        "000010000",
                        "000010000",
                        "000010000",
                        "000010000",
                        "000010000",
                        "000010000",
                        "001111100",
                        "000111000",
                        "000010000"
                    ]
                }
            }

            Row
            {
                id: mainRow
                Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
                Layout.bottomMargin: 10
                spacing: 20

                PixelButton
                {
                    id: dbButton
                    implicitWidth: database.implicitWidth + 16
                    implicitHeight: database.implicitHeight + 16
                    pixelSize: 2
                    Row
                    {
                        id: database
                        anchors.centerIn: parent
                        spacing: 10
                        z: 1
                        Text
                        {
                            text: "Clear Database"
                            font.family: ThaleahFat.fat
                            font.pixelSize: 22
                            color: "white"
                        }
                        PixelSprite
                        {
                            firstPixelColor: "#FFFF00"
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
                    }
                    onClicked:
                    {
                        appController.clearDatabase()
                        main.isOpened = false
                    }
                }


                PixelButton
                {
                    id: listButton
                    implicitWidth: list.implicitWidth + 16
                    implicitHeight: list.implicitHeight + 16
                    pixelSize: 2

                    Row
                    {
                        id: list
                        anchors.centerIn: parent
                        spacing: 10
                        z: 1
                        Text
                        {
                            text: "Clear log list"
                            font.family: ThaleahFat.fat
                            font.pixelSize: 22
                            color: "white"
                        }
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
                    }
                    onClicked:
                    {
                        appController.clearModel()
                        main.isOpened = false
                    }
                }
            }
        }
    }
}
