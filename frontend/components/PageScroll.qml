import QtQuick
import QtQuick.Controls

Row
{
    id: root

    opacity: 0

    scale: 0.9

    visible: false

    function showIf(isEnabled)
    {
        if(isEnabled && !visible)
        {
            visible = true
            opacity = 0
            scale = 0.9

            showAnimation.restart()
        }
        else if(!isEnabled && visible)
        {
            hideAnimation.restart()
        }
    }

    spacing: 5

    ActionButton
    {
        buttonText: "◀"

        buttonHeight: 30

        enabled: appController && appController.currentPage > 1

        onClicked: appController.previousPage()
    }

    Label
    {
        text: `Page ${appController?.currentPage ?? 0}/${appController?.totalPage ?? 0}`

        font.weight: Font.DemiBold

        font.pixelSize: 20
    }

    ActionButton
    {
        buttonText: "▶"

        buttonHeight: 30

        enabled: appController && appController.currentPage < appController.totalPage

        onClicked: appController.nextPage()
    }

    ParallelAnimation
    {
        id: showAnimation

        NumberAnimation
        {
            target: root

            property: "opacity"

            from: 0
            to: 1

            duration: 250

            easing.type: Easing.OutCubic
        }

        NumberAnimation
        {
            target: root

            property: "scale"

            from: 0.9
            to: 1

            duration: 250

            easing.type: Easing.OutCubic
        }
    }

    ParallelAnimation
    {
        id: hideAnimation

        NumberAnimation
        {
            target: root

            property: "opacity"

            from: 1
            to: 0

            duration: 250

            easing.type: Easing.InCubic
        }

        NumberAnimation
        {
            target: root

            property: "scale"

            from: 1
            to: 0.9

            duration: 250

            easing.type: Easing.InCubic
        }

        onFinished:
        {
            root.visible = false
        }
    }
}