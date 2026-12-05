import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import AsyncLogFlow 1.0

Item 
{
    id: main
    height: parent.height * 0.8
    width: parent.width * 0.8
    visible: popup.opacity > 0

    property bool isOpened: false
    
    Rectangle
    {
        id: popup
        anchors.fill: parent
        opacity: main.isOpened ? 1.0 : 0.0
        scale: main.isOpened ? 1.0 : 0.94
        radius: 0
        color: Qt.rgba(5.0 / 255.0, 7.0 / 255.0, 25.0 / 255.0, 1.0)
        border.width: 0
        Behavior on opacity{NumberAnimation{duration: 250;easing.type:Easing.OutCubic}}
        Behavior on scale{NumberAnimation{duration:250;easing.type:Easing.OutBack}}

        Row
        {
            anchors.fill: parent
            z: 0
            Item
            {
                width: parent.width * 0.6
                height: parent.height
                Row
                {
                    anchors.fill: parent
                    spacing: 5
                    AboutHeader
                    {
                        width: parent.width
                        height: parent.height
                    }

                    Rectangle
                    {
                        width: 1
                        color: Qt.rgba(1, 1, 1, 0.15)
                        anchors.top: parent.top
                        anchors.bottom: parent.bottom
                        anchors.topMargin: 10
                        anchors.bottomMargin: 10
                    }
                }
            }

            Item
            {
                width: parent.width * 0.4
                height: parent.height
                Column
                {
                    anchors.top: parent.top
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.leftMargin: 20
                    anchors.rightMargin: 20
                    anchors.topMargin: 50
                    spacing: 10

                    AboutInfo
                    {

                    }


                    AboutFooter
                    {

                    }
                }
            }
        }


        PixelFigure
        {
            anchors.fill: parent
            pixelColor: "#8A2BE2"
            z: 1
        }

        PixelButtonSplash
        {
            buttonText: "Close"
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.margins: 15
            buttonNormal: 0.8
            buttonHovered: 0.85
            buttonPressed: 0.77
            onClicked: main.isOpened = false
            z: 2
        }
    }
}

