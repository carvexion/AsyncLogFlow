pragma Singleton

import QtQuick 2.15

Item
{
    property string italic: jet_breains_mono_italic.name
    property string variable: jet_brains_mono_variable.name

    FontLoader
    {
        id: jet_breains_mono_italic
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/jetBrains_mono/JetBrainsMono-Italic-VariableFont_wght.ttf"
    }

    FontLoader
    {
        id: jet_brains_mono_variable
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/jetBrains_mono/JetBrainsMono-VariableFont_wght.ttf"
    }
}
