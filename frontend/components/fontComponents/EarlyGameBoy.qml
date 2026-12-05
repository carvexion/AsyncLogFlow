pragma Singleton

import QtQuick 2.15

Item
{
    property string normal: early_gameBoy.name

    FontLoader
    {
        id: early_gameBoy
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/early_gameboy/EarlyGameBoy.ttf"
    }
}
