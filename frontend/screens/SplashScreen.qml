import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import AsyncLogFlow 1.0
import QtCore

Item {
    id: main

    property bool hideElements: infoPopup.visible
    property bool musicMuted: false
    signal changeScreen()

    Settings
    {
        category: "audio"
        property alias musicMuted: main.musicMuted
    }

    Item
    {
        id: backgroundContent
        anchors.fill: parent

        AnimatedBackground
        {
            id: animatedBackground
            anchors.fill: parent
            z: 0
        }

        Column
        {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: 100
            spacing: 25
            visible: hideElements ? 0 : 1
            z: 1

            Logo
            {
                id: logo
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Description
            {
                id: description
                anchors.horizontalCenter: parent.horizontalCenter
            }

            Item
            {
                height: 25
                width: 1
            }

            Column
            {
                spacing: 20
                anchors.horizontalCenter: parent.horizontalCenter
                StartButton
                {
                    id: pixelButton
                    anchors.horizontalCenter: parent.horizontalCenter
                    z: 1
                    onClicked:
                    {
                        music.fadeOut()
                        main.changeScreen()
                    }
                }

                PixelButtonSplash
                {
                    id: infoButton
                    buttonText: "About App"
                    anchors.horizontalCenter: parent.horizontalCenter
                    onClicked: infoPopup.isOpened = true
                }
            }
        }

        PixelBordersSplash
        {
            anchors.fill: parent
            z: 1
        }
        PixelLinesShader
        {
            anchors.fill: parent
            z: 0
        }
    }

    Blur
    {
        id: blur
        anchors.fill: parent
        sourceItem: backgroundContent
        visible: main.hideElements
        z: 1
    }

    InfoPopup
    {
        id: infoPopup
        anchors.centerIn: parent
        z: 2
    }

    AmbientMusic
    {
        id: music
        muted: main.musicMuted
    }

    MuteButton
    {
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 30
        muted: main.musicMuted
        onToggled: main.musicMuted = !main.musicMuted
        z: 3
    }
}

