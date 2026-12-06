import QtQuick
import AsyncLogFlow 1.0
import QtQuick.Effects
import QtMultimedia

Item
{
    id: main
    scale: pressed ? 0.96 : hovered ? 1.05 : 1.0
    Behavior on scale{NumberAnimation{duration: main.pressed ? 80 : 150; easing.type: Easing.OutQuad}}

    property bool hovered: mouseArea.containsMouse
    property bool pressed: mouseArea.pressed
    property bool fill: false
    property color fillColor: "#000FFF"
    property color pixelColor: hovered ? "#8A2BE2" : "#000FFF"
    Behavior on pixelColor{ColorAnimation{duration: 150}}
    property int pixelSize: 3
    signal clicked()


    ButtonFigure
    {
        id: mainFigure
        anchors.fill: parent
        pixelSize: main.pixelSize
        pixelColor: main.pixelColor
        fillEnabled: main.hovered
        fillColor: main.fillColor

        SoundEffect
        {
            id: hoverSound
            source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/buttonSounds/asyncflow_button_hover.wav"
            volume: appController.elementsVolume
        }
    }


    MultiEffect
    {
        anchors.fill: mainFigure
        source: mainFigure
        shadowEnabled: true
        shadowOpacity: 0.8
        shadowBlur: 0.8
        blurMax: 32
        shadowScale: 1.0
        shadowHorizontalOffset: 0
        shadowVerticalOffset: 0
        shadowColor: hovered ? "#9400D3": "#1E90FF"
        Behavior on shadowColor{ColorAnimation{duration: 150}}
    }


    MouseArea
    {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        Component.onCompleted: CursorSetting.applyHoverCursor(mouseArea)
        onClicked: main.clicked()
        onEntered: if(appController.useElementsSound)
                       hoverSound.play()
    }
}
