import QtQuick

ShaderEffect
{
    id: effect

    anchors.fill: parent

    property real time: 0

    property real speed: 0.0001

    property bool exiting: effect.Window.window && effect.Window.window.exitConfirmed

    FrameAnimation
    {
        running: !effect.exiting

        onTriggered:
        {
            effect.time += elapsedTime * 0.0001
        }
    }

    fragmentShader:
        "qrc:/local_shaders/LiquiGradient.frag.qsb"
}

