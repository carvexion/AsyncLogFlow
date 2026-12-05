import QtQuick

ShaderEffect
{
    property var sourceTexture

    property vector2d textureSize: Qt.vector2d(width, height)

    property real blurRadius: 1.0

    fragmentShader: "qrc:/all_shaders/blur/HorizontalBlur.frag.qsb"
}
