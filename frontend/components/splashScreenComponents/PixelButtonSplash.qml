import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Effects
import AsyncLogFlow 1.0
import QtMultimedia

Item
{
    id: main
    implicitWidth: sprite.width
    implicitHeight: sprite.height
    width: implicitWidth
    height: implicitHeight
    scale: pressed ? buttonPressed : (hovered ? buttonHovered : buttonNormal)
    Behavior on scale{NumberAnimation{duration: 150}}

    property bool hovered: mouseArea.containsMouse
    property bool pressed: mouseArea.pressed
    property string buttonText: ""
    property real buttonPressed: 0.96
    property real buttonNormal: 1.0
    property real buttonHovered: 1.1
    signal clicked()

    PixelSprite
    {
        id: sprite
        anchors.centerIn: parent
        pixelSize: 4
        firstPixelColor: main.hovered ? "#8A2BE2" : "#000FFF"
        Behavior on firstPixelColor{ColorAnimation{duration: 150}}
        pattern:
            [
            "00011111111111111111111111111111111111111000",
            "00100000000000000000000000000000000000000100",
            "01000000000000000000000000000000000000000010",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "10000000000000000000000000000000000000000001",
            "01000000000000000000000000000000000000000010",
            "00100000000000000000000000000000000000000100",
            "00011111111111111111111111111111111111111000"
        ]

        Item
        {
            id: fill
            readonly property real px: sprite.pixelSize
            width: 44 * px
            height: 15 * px
            opacity: main.hovered ? 1.0 : 0.0
            Behavior on opacity{NumberAnimation{duration: 150}}
            layer.enabled: true

            Rectangle{x: 3 * fill.px; y: 1 * fill.px; width: 38 * fill.px; height: 13 * fill.px; color: "#000FFF"}
            Rectangle{x: 2 * fill.px; y: 2 * fill.px; width: 40 * fill.px; height: 11 * fill.px; color: "#000FFF"}
            Rectangle{x: 1 * fill.px; y: 3 * fill.px; width: 42 * fill.px; height: 9 * fill.px; color: "#000FFF"}
        }

        MouseArea
        {
            id: mouseArea
            anchors.fill: parent
            hoverEnabled: true
            onClicked:
            {
                clickSound.play()
                main.clicked()
            }
            onEntered: hoverSound.play()
            Component.onCompleted: CursorSetting.applyHoverCursor(mouseArea)
        }
    }

    MultiEffect
    {
        anchors.fill: sprite
        source: sprite
        shadowEnabled: true
        shadowBlur: 1.1
        shadowScale: 1.0
        shadowOpacity: hovered ? 1.0 : 0
        shadowHorizontalOffset: 0
        shadowVerticalOffset: 0
        shadowColor: "#8A2BE2"
        Behavior on shadowOpacity{NumberAnimation{duration: 150}}
    }


    Text
    {
        text: main.buttonText
        font.family: ThaleahFat.fat
        font.pixelSize: 25
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter: parent.verticalCenter
        color: "white"
    }


    SoundEffect
    {
        id: hoverSound
        source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/buttonSounds/asyncflow_button_hover.wav"
        volume: 0.4
    }

    SoundEffect
    {
        id: clickSound
        source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/buttonSounds/asyncflow_button_click.wav"
        volume: 0.4
    }
}




