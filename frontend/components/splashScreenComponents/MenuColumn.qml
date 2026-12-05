import QtQuick
import QtQuick.Controls
import Qt5Compat.GraphicalEffects
import AsyncLogFlow 1.0


Column
{
    id: menu
    spacing: 12

    ListModel
    {
        id: internalModel

        ListElement
        {
            iconPath: "qrc:/qt/qml/AsyncLogFlow/resources/icons/listIcons/flash.png"
            itemText: "Fast log parsing"
            itemColor: "#8A2BE2"
        }

        ListElement
        {
            iconPath: "qrc:/qt/qml/AsyncLogFlow/resources/icons/listIcons/square.png"
            itemText: "Multitype formats"
            itemColor: "#8A2BE2"
        }

        ListElement
        {
            iconPath: "qrc:/qt/qml/AsyncLogFlow/resources/icons/listIcons/magnifier.png"
            itemText: "Powerful search and filtering"
            itemColor: "#8A2BE2"
        }

        ListElement
        {
            iconPath: "qrc:/qt/qml/AsyncLogFlow/resources/icons/listIcons/stats.png"
            itemText: "Clear and flexible visualization"
            itemColor: "#8A2BE2"
        }
    }

    Repeater
    {
        model: internalModel

        Row
        {
            spacing: 10

            Item
            {
                width: image.width
                height: image.height

                Image
                {
                    id: image
                    source: model.iconPath
                    visible: false
                    smooth: true
                    width: 24
                    height: 24
                }

                ColorOverlay
                {
                    anchors.fill: image
                    source: image
                    color: model.itemColor
                }
            }

            Label
            {
                text: model.itemText
                font.pixelSize: 22
                color: Qt.rgba(1, 1, 1, 0.50)
                font.family: ThaleahFat.fat
            }
        }
    }
}
