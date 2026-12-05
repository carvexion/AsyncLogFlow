import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    Logo
    {
        id: logo
        anchors.top: parent.top
        anchors.topMargin: parent.height * 0.2
        anchors.horizontalCenter: parent.horizontalCenter
        scale: 0.8
    }
    Description
    {
        id: descriptions
        anchors.top: logo.bottom
        anchors.horizontalCenter: parent.horizontalCenter
        scale: 0.8
    }
    WaveShader
    {
        anchors.top: descriptions.bottom
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
    }
}
