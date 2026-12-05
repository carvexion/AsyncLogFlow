import QtQuick
import QtMultimedia

Item
{
    id: main

    property bool muted: false
    property real targetVolume: 0.25

    function fadeOut()
    {
        fadeIn.stop()
        fadeOutAnim.restart()
    }

    SoundEffect
    {
        id: sfx
        source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/splashAmbient/ambient_loop.wav"
        loops: SoundEffect.Infinite
        muted: main.muted
        volume: 0
    }

    NumberAnimation
    {
        id: fadeIn
        target: sfx
        property: "volume"
        to: main.targetVolume
        duration: 2500
    }

    SequentialAnimation
    {
        id: fadeOutAnim
        NumberAnimation { target: sfx; property: "volume"; to: 0; duration: 500 }
        ScriptAction { script: sfx.stop() }
    }

    Component.onCompleted:
    {
        sfx.play()
        fadeIn.start()
    }
}
