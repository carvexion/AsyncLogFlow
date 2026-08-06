import QtQuick
import QtQuick.Controls
import AsyncLogAnalyzer

Item
{
    id: exitPopup

    anchors.fill: parent

    focus: true

    visible: false

    Keys.onReturnPressed:
    {
        acceptExit()
    }

    signal accepted()

    function showPopup()
    {
        hideAnimation.stop()

        background.visible = true
        exitPopup.visible = true
        overlay.visible = true

        forceActiveFocus()

        background.opacity = 0
        background.scale = 0.9

        overlay.opacity = 0

        showAnimation.restart()
    }

    function hidePopup()
    {
        showAnimation.stop()
        hideAnimation.restart()
    }

    function acceptExit()
    {
        if(!exitPopup.visible)
            return

        accepted()
        hidePopup()
    }

    Rectangle
    {
        id: overlay

        visible: false

        anchors.fill: parent

        color: "black"

        opacity: 0

        MouseArea
        {
            anchors.fill: parent

            onClicked:
            {
                hidePopup()
            }
        }
    }

    Rectangle
    {
        id: background

        anchors.centerIn: parent

        visible: false

        opacity: 0

        radius: 18

        scale: 0.9

        color: "#111827"

        border.color: "#2B3440"

        MouseArea
        {
            anchors.fill: parent

            onClicked:
            {
                mouse.accepted = true
            }
        }

        width: Math.min(400, parent.width * 0.8)

        height: 180

        SequentialAnimation
        {
            id: showAnimation

            ParallelAnimation
            {
                NumberAnimation
                {
                    target: background

                    property: "scale"

                    from: 0.9
                    to: 1

                    duration: 300

                    easing.type: Easing.OutBack
                }

                NumberAnimation
                {
                    target: background

                    property: "opacity"

                    from: 0
                    to: 1

                    duration: 300

                    easing.type: Easing.OutQuad
                }

                NumberAnimation
                {
                    target: overlay

                    property: "opacity"

                    from: 0
                    to: 0.5

                    duration: 300
                }
            }
        }


        SequentialAnimation
        {
            id: hideAnimation

            ParallelAnimation
            {
                NumberAnimation
                {
                    target: background

                    property: "scale"

                    from: 1
                    to: 0.9

                    duration: 300

                    easing.type: Easing.InBack
                }

                NumberAnimation
                {
                    target: background

                    property: "opacity"

                    from: 1
                    to: 0

                    duration: 300

                    easing.type: Easing.InQuad
                }

                NumberAnimation
                {
                    target: overlay

                    property: "opacity"

                    from: 0.5
                    to: 0

                    duration: 300
                }
            }

            ScriptAction
            {
                script:
                {
                    background.visible = false
                    exitPopup.visible = false
                    overlay.visible = false
                }
            }
        }

        Column
        {
            anchors.centerIn: parent

            spacing: 20

            width: parent.width

            Label
            {
                text: "😢 Are you sure you want to exit ?"
                anchors.horizontalCenter: parent.horizontalCenter
                color: "White"
                font.weight: Font.DemiBold
                font.pixelSize: 23

            }

            Row
            {
                spacing: 20
                anchors.horizontalCenter: parent.horizontalCenter

                ActionButton
                {
                    buttonText: "Yes"

                    onClicked:
                    {
                        acceptExit()
                    }
                }

                ActionButton
                {
                    buttonText: "No"

                    onClicked:
                    {
                        if(exitPopup.visible)
                        {
                            hidePopup()
                        }
                    }
                }
            }
        }
    }
}
