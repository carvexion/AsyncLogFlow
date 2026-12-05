pragma Singleton

import QtQuick 2.15

Item
{
    property string regular: press_start_2p.name

    FontLoader
    {
        id: press_start_2p
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/press_start2p/PressStart2P-Regular.ttf"
    }
}
