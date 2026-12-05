import QtQuick
import QtQuick.Controls

Item
{
    id: root

    width: buttonWidth
    height: buttonHeight

    property int buttonWidth: 160

    property int buttonHeight: 70

    property string buttonText: "export"

    property bool pressed: mouseArea.pressed

    property bool hovered: mouseArea.containsMouse

    signal clicked()

    Rectangle
    {
        anchors.fill: parent

        gradient: Gradient
        {
            GradientStop
            {
                position: 0.0

                color: root.hovered
                       ? Qt.rgba(0.3, 0.5, 0.8, 0.6)
                       : Qt.rgba(0.15, 0.25, 0.4, 0.45)

                Behavior on color
                {
                    ColorAnimation
                    {
                        duration: 200
                    }
                }
            }

            GradientStop
            {
                position: 1.0

                color: Qt.rgba(0.05, 0.08, 0.15, 0.6)
            }
        }

        opacity: root.hovered ? 1.0 : 0.8

        scale: root.pressed ? 0.95 : root.hovered ? 1.05 : 1.0

        radius: 18

        Behavior on scale
        {
            NumberAnimation
            {
                duration: 120
            }
        }

        Behavior on opacity
        {
            NumberAnimation
            {
                duration: 120
            }
        }

        Text
        {
            anchors.centerIn: parent

            text: root.buttonText

            font.pixelSize: 20
            font.weight: Font.Medium

            color: "#E5E7EB"
        }

        MouseArea
        {
            id: mouseArea

            anchors.fill: parent

            hoverEnabled: true

            cursorShape: Qt.PointingHandCursor

            onClicked: root.clicked()
        }

        border.color: Qt.rgba(0.2, 0.7, 1, 0.5)
        border.width: 1
    }
}