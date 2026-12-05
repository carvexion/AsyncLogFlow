pragma Singleton

import QtQuick 2.15

Item
{
    property string fat: thaleah_fat.name

    FontLoader
    {
        id: thaleah_fat
        source: "qrc:/qt/qml/AsyncLogFlow/resources/fonts/thaleah_fat/ThaleahFat.ttf"
    }
}
