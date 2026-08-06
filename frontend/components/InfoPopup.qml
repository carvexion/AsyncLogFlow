import QtQuick
import QtQuick.Controls
import AsyncLogAnalyzer

Item
{
    id: popup

    property int popupWidth: 0

    property int popupHeight: 0

    property int headerHeight: 70

    function showInfo(width,height,title, text)
    {
        popup.popupWidth = width
        popup.popupHeight = height
        popup.title = title
        popup.text = text
        showPopup()
    }

    anchors.fill: parent

    visible: false
    focus: true

    function showPopup()
    {
        hideAnimation.stop()
        popup.visible = true

        forceActiveFocus()

        dialog.opacity = 0
        dialog.scale = 0.9

        showAnimation.restart()
    }

    function hidePopup()
    {
        showAnimation.stop()
        hideAnimation.restart()
    }

    property string title: ""

    property string text: ""

    Rectangle
    {
        id: overlay

        anchors.fill: parent

        color: "black"

        opacity: 0

        visible: popup.visible

        MouseArea
        {
            anchors.fill: parent

            onClicked:
            {
                popup.hidePopup()
            }
        }
    }

    Rectangle
    {
        id: dialog

        MouseArea
        {
            anchors.fill: parent

            onClicked:
            {
                mouse.accepted = true
            }
        }

        opacity: 0
        scale: 0.9

        radius: 18

        width: Math.min(popupWidth, parent.width * 0.9)
        height: Math.min(popupHeight, parent.height * 0.9)

        color: "#111827"
        border.color: "#2B3440"

        anchors.centerIn: parent

        Column
        {
            anchors.fill: parent
            anchors.margins: 20

            spacing: 20

            Label
            {
                text: popup.title

                color: "white"

                font.pixelSize: 28
                font.bold: true

                anchors.horizontalCenter: parent.horizontalCenter
            }

            Label
            {
                width: parent.width

                font.weight: Font.DemiBold

                text: popup.text

                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter

                wrapMode: Text.WordWrap



                color: "white"

                font.pixelSize: 23
            }
        }

        ExtraButton
        {
            anchors.right: parent.right
            anchors.top: parent.top
            onClicked:
            {
                popup.hidePopup()
            }
        }
    }

    SequentialAnimation
    {
        id: showAnimation

        ParallelAnimation
        {
            NumberAnimation
            {
                target: dialog

                property: "scale"

                from: 0.9
                to: 1

                duration: 300
            }

            NumberAnimation
            {
                target: dialog

                property: "opacity"

                from: 0
                to: 1

                duration: 300

                easing.type: Easing.OutBack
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
                target: dialog

                property: "scale"

                from: 1
                to: 0.9

                duration: 300
            }

            NumberAnimation
            {
                target: dialog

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
                popup.visible = false
                overlay.opacity = 0
            }
        }
    }
}
