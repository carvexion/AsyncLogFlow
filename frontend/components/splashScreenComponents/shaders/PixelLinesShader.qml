import QtQuick

ShaderEffect
{
    id: effect

    property real time: 0.0
    property vector2d resolution: Qt.vector2d(width, height)

    layer.enabled: true
    layer.smooth: false
    layer.textureSize: Qt.size(Math.max(1, Math.floor(width / 3)),
                               Math.max(1, Math.floor(height / 3)))

    fragmentShader: "qrc:/all_shaders/PixelLines.frag.qsb"
    property real acc: 0
    FrameAnimation
    {
        running: effect.visible
        onTriggered:
        {
            effect.acc += frameTime
            if(effect.acc >= 1.0 / 30.0)
            {
                effect.time += effect.acc
                effect.acc = 0
            }
        }
    }
}
