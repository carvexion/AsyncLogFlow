import QtQuick

ShaderEffect
{
    id: effect

    property real time: 0.0
    property color targetColor: "black"
    property variant sourceTexture

    FrameAnimation
    {
        running: true

        onTriggered:
        {
            effect.time += frameTime
        }
    }

    fragmentShader: "qrc:/all_shaders/MenuColumn.frag.qsb"
}
