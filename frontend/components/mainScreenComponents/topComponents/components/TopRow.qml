import QtQuick
import Qt5Compat.GraphicalEffects
import QtQuick.Layouts
import QtQuick.Effects
import QtQuick.Window
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight

    property bool settingHovered: settingArea.containsMouse
    property bool fullHovered: fullScreenArea.containsMouse
    signal openSetting()

    RowLayout
    {
        id: row
        anchors.fill: parent
        spacing: 20
        PixelFigure
        {
            Layout.preferredWidth: 30
            Layout.preferredHeight: 30
            pixelSize: 1
            pixelColor: "#8A2BE2"

            PixelSprite
            {
                firstPixelColor: "white"
                pixelSize: 2
                anchors.centerIn: parent
                pattern:
                    [
                    "101111111",
                    "000000000",
                    "000000000",
                    "111111111",
                    "000000000",
                    "000000000",
                    "111111101"
                ]
            }
        }

        Text
        {
            text: "Async Log Analyzer"
            color: "white"
            font.pixelSize: 20
            font.bold: true
            font.family: PressStart2P.regular
            Layout.alignment: Qt.AlignVCenter
        }


        PixelFigure
        {
            Layout.preferredWidth: 75
            Layout.preferredHeight: 30
            pixelSize: 2
            pixelColor: "#000FFF"
            Layout.alignment: Qt.AlignVCenter

            Row
            {
                spacing: 8
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 10
                Rectangle
                {
                    radius: 100
                    color: "green"
                    width: 10
                    height: 10
                    anchors.verticalCenter: parent.verticalCenter
                }
                Text
                {
                    text: "IDLE"
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 15
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
            }
        }

        Item{Layout.fillWidth: true}

        Row
        {
            Layout.alignment: Qt.AlignRight
            spacing: 10

            Item
            {
                width: 30
                height: 30
                scale: settingArea.pressed ? 0.96 : settingHovered ? 1.05 : 1.0
                Behavior on scale{NumberAnimation{duration: 150}}
                PixelFigure
                {
                    id: settingFigure
                    anchors.fill: parent
                    pixelSize: 1
                    pixelColor: main.settingHovered ? "#8A2BE2" : "#000FFF"

                    Image
                    {
                        id: image
                        source: "qrc:/qt/qml/AsyncLogFlow/resources/icons/setting.png"
                        anchors.centerIn: parent
                        smooth: false
                        visible: false
                        width: 15
                        height: 15
                    }

                    ColorOverlay
                    {
                        source: image
                        anchors.fill: image
                        color: "white"
                    }

                    MouseArea
                    {
                        id: settingArea
                        anchors.fill: parent
                        hoverEnabled: true
                        Component.onCompleted: CursorSetting.applyHoverCursor(settingArea)
                        onClicked: main.openSetting()
                    }
                }

                MultiEffect
                {
                    source: settingFigure
                    anchors.fill: settingFigure
                    shadowEnabled: true
                    shadowBlur: 1.1
                    shadowScale: 1.0
                    shadowOpacity: main.settingHovered ? 1.0 : 0.0
                    blurMax: 16
                    shadowColor: "#8A2BE2"
                    Behavior on shadowOpacity{NumberAnimation{duration: 150}}
                }
            }

            Item
            {
                width: 30
                height: 30
                scale: fullScreenArea.pressed ? 0.96 : main.fullHovered ? 1.05 : 1.0
                Behavior on scale{NumberAnimation{duration: 150}}
                PixelFigure
                {
                    id: screenFigure
                    anchors.fill: parent
                    pixelSize: 1
                    pixelColor: fullHovered ? "#8A2BE2" : "#000FFF"
                    Behavior on pixelColor{ColorAnimation{duration: 150}}

                    PixelSprite
                    {
                        pixelSize: 2
                        firstPixelColor: "white"
                        anchors.centerIn: parent
                        pattern:
                            [
                            "111000000111",
                            "100000000001",
                            "100000000001",
                            "000011110000",
                            "000111110000",
                            "000011110000",
                            "100000000001",
                            "100000000001",
                            "111000000111",
                        ]
                    }

                    MouseArea
                    {
                        id: fullScreenArea
                        anchors.fill: parent
                        hoverEnabled: true
                        Component.onCompleted: CursorSetting.applyHoverCursor(fullScreenArea)
                        onClicked:
                        {
                            const w = Window.window
                            if(!w) return
                            w.visibility = (w.visibility === Window.FullScreen)
                                        ? Window.Windowed
                                        : Window.FullScreen
                        }
                    }
                }

                MultiEffect
                {
                    source: screenFigure
                    anchors.fill: screenFigure
                    shadowEnabled: true
                    shadowBlur: 1.1
                    shadowScale: 1.0
                    shadowOpacity: main.fullHovered ? 1.0 : 0.0
                    blurMax: 16
                    shadowColor: "#8A2BE2"
                    Behavior on shadowOpacity{NumberAnimation{duration: 150}}
                }
            }
        }
    }
}
