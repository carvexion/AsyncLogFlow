import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import AsyncLogFlow 1.0

Item
{
    id: main
    visible: mainFigure.opacity > 0

    property bool isOpened: false
    property bool isChanged: false
    property bool enableApply: main.isChanged &&
                               offsetInput.acceptableInput &&
                               limitInput.acceptableInput &&
                               offsetInput.text.length > 0 &&
                               limitInput.text.length > 0
    property string initialOffset: "20"
    property string initialLimit: "80"

    function updateChangedState()
    {
        main.isChanged = offsetInput.text !== initialOffset || limitInput.text !== initialLimit
    }

    PixelFigure
    {
        id: mainFigure
        anchors.fill: parent
        pixelColor: "#000FFF"
        pixelSize: 2
        opacity: 0
        scale: 0
        Rectangle
        {
            anchors.fill: parent
            anchors.margins: 3
            color: "#1A1A1A"
            z: 0
        }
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
                z: 1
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
                onClicked:
                {
                    main.isOpened = false
                    main.isChanged = false
                }
            }
        }

        states:
            [
            State
            {
                name: "PaginationPanelStates"
                when: main.isOpened
                PropertyChanges{target: mainFigure; opacity: 1.0; scale: 1.0}
            }
        ]

        transitions:
            [
            Transition
            {
                from: "*"; to: "*"
                ParallelAnimation
                {
                    NumberAnimation
                    {
                        properties: "opacity,scale"
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }
            }
        ]

        ColumnLayout
        {
            spacing: 20
            anchors.fill: parent
            z: 1
            Text
            {
                Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                Layout.topMargin: 40
                text: "Description"
                font.family: ThaleahFat.fat
                font.pixelSize: 35
                color: "white"
            }
            Text
            {
                Layout.fillWidth: true
                Layout.rightMargin: 30
                Layout.leftMargin: 30
                wrapMode: Text.WordWrap
                horizontalAlignment: Text.AlignHCenter
                text: "If you use pagination you'll load logs with pagination settings, "
                      + "that you can change in pagination settings. When you turn on pagination "
                      + "you change your load format remember it. Also load button icon will change and it can "
                      + "help you to understand which format is active now."
                font.family: ThaleahFat.fat
                font.pixelSize: 25
                color: "white"
            }

            Row
            {
                spacing: 10
                Layout.alignment: Qt.AlignHCenter
                z: 1
                PaginationInput
                {
                    id: offsetInput
                    title: "offset"
                    placeholder: "20"
                    minValue: 0
                    maxValue: 1000
                    onEdited: main.updateChangedState()
                }

                PaginationInput
                {
                    id: limitInput
                    title: "Limit"
                    placeholder: "80"
                    minValue: 1
                    maxValue: 100000
                    onEdited: main.updateChangedState()
                }
            }

            Item
            {
                id: applyCont
                Layout.preferredWidth: 80
                Layout.preferredHeight: 40
                Layout.alignment: Qt.AlignRight | Qt.AlignBottom
                Layout.bottomMargin: 20
                Layout.rightMargin: 20
                scale: 0.0
                opacity: 0.0
                states:
                [
                    State
                    {
                        name: "ApplyButtonStates"
                        when: main.isChanged
                        PropertyChanges{target: applyCont; scale: 1.0; opacity: 1.0}
                    }
                ]
                transitions:
                [
                    Transition
                    {
                        from: "*"; to: "*"
                        ParallelAnimation
                        {
                            NumberAnimation
                            {
                                properties: "opacity,scale"
                                duration: 150
                                easing.type: Easing.OutCubic
                            }
                        }
                    }
                ]

                PixelFigure
                {
                    id: applyFigure
                    anchors.fill: parent
                    pixelSize: 2
                    pixelColor: "green"
                    scale: applyArea.pressed ? 0.96 : applyArea.containsMouse ? 1.05 : 1.0
                    Behavior on scale{NumberAnimation{duration: 150}}
                    enabled: main.enableApply
                    Rectangle
                    {
                        anchors.fill: parent
                        anchors.margins: 2
                        color: "green"
                        z: 0
                    }

                    Text
                    {
                        text: "Apply"
                        font.family: ThaleahFat.fat
                        font.pixelSize: 22
                        color: "white"
                        anchors.centerIn: parent
                        z: 1
                    }
                    MouseArea
                    {
                        id: applyArea
                        anchors.fill: parent
                        hoverEnabled: true
                        enabled: main.enableApply
                        Component.onCompleted: CursorSetting.applyHoverCursor(applyArea)
                        onClicked:
                        {
                            appController.savePaginationSettings(limitInput.text, offsetInput.text)
                            main.initialOffset = offset.text
                            main.initialLimit = limit.text
                            main.isChanged = false
                        }
                    }
                }
                MultiEffect
                {
                    anchors.fill: applyFigure
                    source: applyFigure
                    shadowEnabled: true
                    shadowScale: 1.1
                    shadowBlur: 1.0
                    shadowOpacity: applyArea.containsMouse ? 1.0 : 0.0
                    shadowHorizontalOffset: 0.0
                    shadowVerticalOffset: 0.0
                    shadowColor: "green"
                    Behavior on shadowOpacity{NumberAnimation{duration: 150}}
                }
            }
        }
    }
}

