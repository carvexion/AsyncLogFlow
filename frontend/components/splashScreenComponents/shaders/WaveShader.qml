import QtQuick



ShaderEffect
{
    id: wave

    property real time: 0.0
    property real aspect: height > 0 ? width / height : 1.0


    fragmentShader: "qrc:/all_shaders/Wave.frag.qsb"

    FrameAnimation
    {
        running: true
        onTriggered: wave.time += frameTime
    }
}

