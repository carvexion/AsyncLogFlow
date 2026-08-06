import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ProgressBar
{

    id: progress

    background: Rectangle
    {
        radius: 8
        color: "#1F2937"
        clip: true
    }

    contentItem: Item
    {
        anchors.fill: parent

        Rectangle
        {
            width: progress.visualPosition * parent.width

            Behavior on width
            {
                NumberAnimation
                {
                    duration: 150
                }
            }

            height: parent.height

            radius: 8

            color: "#22C55E"
        }
    }

    from: 0
    to: 100

    value: appController ? appController.progress : 0
}
