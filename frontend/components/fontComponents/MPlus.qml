pragma Singleton

import QtQuick 2.15

Item
{
    property string black: m_plus_rounded_1c_black.name
    property string extraBold: m_plus_rounded_1c_extraBold.name
    property string bold: m_plus_rounded_1c_bold.name
    property string medium: m_plus_rounded_1c_medium.name
    property string light:  m_plus_rounded_1c_light.name
    property string regular: m_plus_rounded_1c_regular.name
    property string thin: m_plus_rounded_1c_thin.name

    FontLoader
    {
        id: m_plus_rounded_1c_black
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Black.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_extraBold
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-ExtraBold.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_bold
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Bold.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_medium
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Medium.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_light
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Light.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_regular
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Regular.ttf"
    }

    FontLoader
    {
        id: m_plus_rounded_1c_thin
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/m_plus_rounded_1c/MPLUSRounded1c-Thin.ttf"
    }
}
