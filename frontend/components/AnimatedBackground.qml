import QtQuick

ShaderEffect
{
    id: effect

    property real time: 0

    FrameAnimation
    {
        running: true

        onTriggered:
        {
            effect.time += frameTime
        }
    }

    fragmentShader:
        "qrc:/all_shaders/LiquiGradient.frag.qsb"
}

