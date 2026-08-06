import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    id: root

    property int limit: Number(textField1.text)

    property int offset: Number(textField2.text)


    function showIf(isEnabled)
    {
        if(isEnabled)
        {
            paginationPanel.visible = true
            paginationPanel.scale = 0.8
            paginationPanel.opacity = 0

            animationShow.restart()
        }
        else
        {
            animationHide.restart()
        }
    }

    ParallelAnimation
    {
        id: animationShow

        NumberAnimation
        {
          target: paginationPanel

          property: "opacity"

          from: 0
          to: 1

          duration: 250
        }

        NumberAnimation
        {
            target: paginationPanel

            property: "scale"

            from: 0.8
            to: 1

            duration: 250

            easing.type: Easing.OutBack
        }
    }

    ParallelAnimation
    {
        id: animationHide

        NumberAnimation
        {
            target: paginationPanel

            property: "opacity"

            from: 1
            to: 0

            duration: 250
        }

        NumberAnimation
        {
            target: paginationPanel

            property: "scale"

            from: 1
            to: 0.8

            duration: 250

            easing.type: Easing.InQuad
        }

        onFinished:
        {
            paginationPanel.visible = false
        }
    }

    Rectangle
    {
        id: paginationPanel

        visible: false

        width: 270
        height: 65

        opacity: 0

        scale: 0.8

        radius: 18

        gradient: Gradient
        {
            GradientStop
            {
                position: 0.0

                color: Qt.rgba(0.15, 0.25, 0.4, 0.45)
            }

            GradientStop
            {
                position: 1.0

                color: Qt.rgba(0.05, 0.08, 0.15, 0.6)
            }
        }

        border.color: Qt.rgba(0.2, 0.7, 1, 0.5)
        border.width: 1

        RowLayout
        {
            anchors.fill: parent
            anchors.margins: 8
            spacing: 5

            Label
            {
                text: "Limit"
                font.weight: Font.DemiBold
                font.pixelSize: 20
                color: "#E5E7EB"

            }

            TextField
            {
                id: textField1
                Layout.preferredHeight: 36
                Layout.preferredWidth: 60
                placeholderText: "20"
            }

            Label
            {
                text: "Offset"
                font.weight: Font.DemiBold
                font.pixelSize: 20
                color: "#E5E7EB"
            }

            TextField
            {
                id: textField2
                Layout.preferredHeight: 36
                Layout.preferredWidth: 60
                placeholderText: "0"
            }
        }
    }
}

