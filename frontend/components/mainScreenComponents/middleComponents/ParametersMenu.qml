import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Controls.Basic
import AsyncLogFlow 1.0

Item
{
    id: main
    property bool isOpened: false
    property bool isChanged: false
    property bool enableApply: main.isChanged &&
                               offsetValid && limitValid &&
                               offsetText.length > 0 && limitText.length > 0
    property bool offsetValid: true
    property bool limitValid: true
    property string initialOffset: appController.limitValue
    property string initialLimit: appController.offsetValue
    property int currentPage: 0
    property string offsetText: initialOffset
    property string limitText: initialLimit

    function updateChangedState()
    {
        main.isChanged = offsetText !== initialOffset || limitText !== initialLimit
    }

    onIsOpenedChanged:
    {
        if(!isOpened)
        {
            offsetText = initialOffset
            limitText = initialLimit
            offsetValid = true
            limitValid = true
            isChanged = false
        }
    }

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
                from: ""; to: "visibleStates"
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
                from: "visibleStates"; to: ""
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

        ColumnLayout
        {
            spacing: 10
            anchors.fill: parent
            z: 1

            StackView
            {
                id: stack
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                initialItem: pageOne

                pushEnter: Transition
                {
                    ParallelAnimation
                    {
                        NumberAnimation{property: "x"; from: stack.width * 0.3; to: 0; duration: 220; easing.type: Easing.OutCubic}
                        NumberAnimation{property: "opacity"; from: 0; to: 1; duration: 220}
                    }
                }
                pushExit: Transition
                {
                    ParallelAnimation
                    {
                        NumberAnimation{property: "x"; from: 0; to: -stack.width * 0.3; duration: 220; easing.type: Easing.OutCubic}
                        NumberAnimation{property: "opacity"; from: 1; to: 0; duration: 150}
                    }
                }
                popEnter: Transition
                {
                    ParallelAnimation
                    {
                        NumberAnimation{property: "x"; from: -stack.width * 0.3; to: 0; duration: 220; easing.type: Easing.OutCubic}
                        NumberAnimation{property: "opacity"; from: 0; to: 1; duration: 220}
                    }
                }
                popExit: Transition
                {
                    ParallelAnimation
                    {
                        NumberAnimation{property: "x"; from: 0; to: stack.width * 0.3; duration: 220; easing.type: Easing.OutCubic}
                        NumberAnimation{property: "opacity"; from: 1; to: 0; duration: 150}
                    }
                }
            }
            PopupScroll
            {
                Layout.alignment: Qt.AlignHCenter | Qt.AlignBottom
                Layout.bottomMargin: 10
                backward: main.currentPage === 1
                page: main.currentPage + 1
                onClicked:
                {
                    if(main.currentPage === 0){stack.push(pageTwo); main.currentPage = 1}
                    else{stack.pop(); main.currentPage = 0}}
            }
        }
    }

    Component
    {
        id: pageOne
        Item
        {
            ColumnLayout
            {
                anchors.fill: parent
                spacing: 10
                Text
                {
                    Layout.alignment: Qt.AlignTop | Qt.AlignHCenter
                    Layout.topMargin: 20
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
                        Component.onCompleted: text = main.offsetText
                        onEdited:
                        {
                            main.offsetText = text
                            main.offsetValid = acceptableInput
                            main.updateChangedState()
                        }
                        Connections
                        {
                            target: main
                            function onOffsetTextChanged()
                            {
                                if(offsetInput.text !== main.offsetText)
                                    offsetInput.text = main.offsetText
                            }
                        }
                    }
                    PaginationInput
                    {
                        id: limitInput
                        title: "Limit"
                        placeholder: "80"
                        minValue: 1
                        maxValue: 100000
                        Component.onCompleted: text = main.limitText
                        onEdited:
                        {
                            main.limitText = text
                            main.limitValid = acceptableInput
                            main.updateChangedState()
                        }
                        Connections
                        {
                            target: main
                            function onLimitTextChanged()
                            {
                                if(limitInput.text !== main.limitText)
                                    limitInput.text = main.limitText
                            }
                        }
                    }
                }
                Item{Layout.preferredHeight: 20}
            }
        }
    }

    Component
    {
        id: pageTwo
        Item
        {
            ColumnLayout
            {
                anchors.fill: parent
                spacing: 20

                Text
                {
                    text: "VOLUME SETTING"
                    font.family: ThaleahFat.fat
                    font.pixelSize: 30
                    color: "white"
                    Layout.alignment: Qt.AlignHCenter | Qt.AlignTop
                    Layout.topMargin: 20
                }

                Item{Layout.fillHeight: true}

                RowLayout
                {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 10
                    Text
                    {
                        text: "UI ELEMENTS VOLUME"
                        font.family: ThaleahFat.fat
                        font.pixelSize: 25
                        color: "white"
                    }
                    CustomSlider
                    {
                        value: appController.elementsVolume
                        onMoved: appController.setElementsVolume(value)
                    }
                }
                RowLayout
                {
                    Layout.alignment: Qt.AlignHCenter
                    spacing: 10
                    Text
                    {
                        text: "NOTIFICATION VOLUME"
                        font.family: ThaleahFat.fat
                        font.pixelSize: 25
                        color: "white"
                    }
                    CustomSlider
                    {
                        value: appController.notificationVolume
                        onMoved: appController.setNotificationVolume(value)
                    }
                }
                Item{Layout.fillHeight: true}
            }
        }
    }

    Item
    {
        id: applyCont
        width: 80
        height: 40
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 20
        anchors.rightMargin: 20
        scale: 0.0
        opacity: 0.0
        z: 2
        states:
            [
            State
            {
                name: "ApplyButtonStates"
                when:  main.isOpened && main.isChanged && main.currentPage === 0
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
            scale: applyArea.pressed ? 0.9 : applyArea.containsMouse ? 1.05 : 1.0
            Behavior on scale{NumberAnimation{duration: applyArea.pressed ? 100 : 150}}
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
                    appController.savePaginationSettings(Number(main.limitText), Number(main.offsetText))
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


