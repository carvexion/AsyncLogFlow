import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import AsyncLogFlow 1.0

Item
{
    id: main
    visible: menu.opacity > 0

    Component.onCompleted: CursorSetting.applyBaseCursor(main)
    property bool isOpened: false
    signal backClicked()

    states: [
        State {
            name: "visibleState"
            when: main.isOpened

            PropertyChanges {target: menu; opacity: 1; scale: 1.0}
        }
    ]

    transitions: [
        Transition
        {
            from: ""; to: "visibleState"
            ParallelAnimation
            {
                NumberAnimation
                {
                    target: menu; property: "opacity"
                    duration: 150; easing.type: Easing.OutCubic
                }

                NumberAnimation
                {
                    target: menu; properties: "scale"
                    duration: 200; easing.type: Easing.OutCubic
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
                    target: menu; property: "opacity"
                    duration: 100; easing.type: Easing.InOutQuad
                }
                NumberAnimation
                {
                    target: menu; property: "scale"
                    from: 1; to: 0.95
                    duration: 120; easing.type: Easing.InCubic
                }
            }
        }

    ]

    PixelFigure
    {
        id: menu
        pixelSize: 2
        pixelColor: "#1E90FF"
        anchors.fill: parent
        opacity: 0.0
        scale: 0.9

        Rectangle
        {
            anchors.fill: parent
            color: "#1E1E1E"
            anchors.margins: 3
            opacity: 1
        }

        PixelFigure
        {
            width: 30
            height: 30
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.rightMargin: 10
            anchors.topMargin: 10
            pixelSize: 2
            pixelColor: "#E0FFFF"
            z: 2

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
                id: exitButton
                anchors.fill: parent
                hoverEnabled: true
                Component.onCompleted: CursorSetting.applyHoverCursor(exitButton)
                onClicked: main.isOpened = false
            }
        }

        SettingList
        {
            anchors.fill: parent
            onBackClicked: main.backClicked()
        }
    }
}
