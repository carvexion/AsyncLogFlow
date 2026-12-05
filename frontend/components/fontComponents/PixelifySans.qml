pragma Singleton

import QtQuick 2.15

Item
{
    property string bold: pixelify_sans_bold.name

    FontLoader
    {
        id: pixelify_sans_bold
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/pixelify_sans/static/PixelifySans-Bold.ttf"
    }
}
