import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    signal openSetting()
    TopBorders
    {
        anchors.fill: parent
        anchors.margins: 2
    }

    TopRow
    {
        id: topRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 40
        anchors.rightMargin: 40
        onOpenSetting: main.openSetting()
    }
}
