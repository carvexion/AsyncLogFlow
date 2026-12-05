import QtQuick
import AsyncLogFlow 1.0

Item {
    id: main

    property Item sourceItem

    property real blurRadius: 3.0

    ShaderEffectSource {
        id: originalTexture
        anchors.fill: parent
        sourceItem: main.sourceItem
        live: true
        hideSource: false
    }

    HorizontalBlurShader {
        id: horizontalBlur
        anchors.fill: parent
        sourceTexture: originalTexture
        blurRadius: main.blurRadius
    }

    ShaderEffectSource {
        id: horizontalTexture
        anchors.fill: parent
        sourceItem: horizontalBlur
        live: true
        hideSource: false
    }

    VerticalBlurShader {
        anchors.fill: parent
        sourceTexture: horizontalTexture
        blurRadius: main.blurRadius
    }
}