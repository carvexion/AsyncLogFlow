import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import QtQuick.Effects
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: pageRow.implicitWidth +  10
    implicitHeight: pageRow.implicitHeight + 10
    visible: appController.usePagination && !appController.processing

    property bool hoveredLeft: leftArea.containsMouse
    property bool hoveredRight: rightArea.containsMouse

    signal openPaginationSettings()

    Row
    {
        id: pageRow
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 10
        spacing: 20
        z: 1

        Item
        {
            implicitWidth: left.implicitWidth + 70
            implicitHeight: left.implicitHeight + 25
            scale: leftArea.pressed ? 0.96 : main.hoveredLeft ? 1.05 : 1.0
            Behavior on scale{NumberAnimation{duration: 150}}

            PixelFigure
            {
                id: leftFigure
                pixelSize: 1
                pixelColor: hoveredLeft ? "#8A2BE2" : "#000FFF"
                anchors.fill: parent
                fillEnabled: main.hoveredLeft
                fillColor: "#000FFF"
                Behavior on pixelColor{ColorAnimation{duration: 150}}

                PixelSprite
                {
                    id: left
                    anchors.centerIn: parent
                    firstPixelColor: "white"
                    pixelSize: 2
                    pattern:
                        [
                        "00000111",
                        "00001110",
                        "00011100",
                        "00111000",
                        "01110000",
                        "11100000",
                        "01110000",
                        "00111000",
                        "00011100",
                        "00001110",
                        "00000111"
                    ]
                }
                MouseArea
                {
                    id: leftArea
                    anchors.fill: parent
                    hoverEnabled: true
                    Component.onCompleted: CursorSetting.applyHoverCursor(leftArea)
                    onClicked: appController.previousPage()
                }
            }

            MultiEffect
            {
                source: leftFigure
                anchors.fill: leftFigure
                shadowEnabled: true
                shadowBlur: 1.0
                shadowOpacity: hoveredLeft ? 1.0 : 0
                shadowScale: 1.0
                blurMax: 16
                shadowColor: "#8A2BE2"
            }
        }

        Text
        {
            id: pages
            text: "PAGE " + appController.currentPage + "/" + appController.totalPage
            font.pixelSize: 15
            font.family: JetBrainsMono.italic
            color: "#00FFFF"
            anchors.verticalCenter: parent.verticalCenter
        }

        Item
        {
            implicitWidth: right.implicitWidth + 70
            implicitHeight: right.implicitHeight + 25
            scale: rightArea.pressed ? 0.96 : main.hoveredRight ? 1.05 : 1.0
            Behavior on scale{NumberAnimation{duration: 150}}

            PixelFigure
            {
                id: rightFigure
                pixelSize: 1
                pixelColor: hoveredRight ? "#8A2BE2" : "#000FFF"
                anchors.fill: parent
                fillEnabled: main.hoveredRight
                fillColor: "#000FFF"
                Behavior on pixelColor{ColorAnimation{duration: 150}}
                PixelSprite
                {
                    id: right
                    anchors.centerIn: parent
                    firstPixelColor: "white"
                    pixelSize: 2
                    pattern:
                        [
                        "00000111",
                        "00001110",
                        "00011100",
                        "00111000",
                        "01110000",
                        "11100000",
                        "01110000",
                        "00111000",
                        "00011100",
                        "00001110",
                        "00000111"
                    ]
                    transform: Scale
                    {
                        origin.x: right.width / 2
                        origin.y: right.height / 2
                        xScale: -1
                        yScale: 1
                    }
                }
                MouseArea
                {
                    id: rightArea
                    anchors.fill: parent
                    hoverEnabled: true
                    Component.onCompleted: CursorSetting.applyHoverCursor(rightArea)
                    onClicked: appController.nextPage()
                }
            }
            MultiEffect
            {
                source: rightFigure
                anchors.fill: rightFigure
                shadowEnabled: true
                shadowBlur: 1.0
                shadowOpacity: hoveredRight ? 1.0 : 0
                shadowScale: 1.0
                blurMax: 16
                shadowColor: "#8A2BE2"
            }
        }
    }
}

