import QtQuick
import QtQuick.Controls

Slider
{
    id: elementsSound
    from: 0.0
    to: 1.0
    value: 0.4
    stepSize: 0.1
    snapMode: Slider.SnapAlways
    implicitWidth: 400
    implicitHeight: 36

    Component.onCompleted: CursorSetting.applyHoverCursor(elementsSound)

    readonly property int tickCount: Math.round((to - from) / stepSize) + 1

    background: Item
    {
        x: elementsSound.leftPadding
        y: elementsSound.topPadding
        width: elementsSound.availableWidth
        height: elementsSound.availableHeight

        Rectangle
        {
            id: track
            y: parent.height / 2 - height / 2
            width: parent.width
            height: 6
            color: "#000B35"
        }

        Rectangle
        {
            y: track.y
            height: track.height
            width: elementsSound.visualPosition * (parent.width - handleItem.width) + handleItem.width / 2
            color: "#4169E1"
        }

        Repeater
        {
            model: elementsSound.tickCount
            delegate: Rectangle
            {
                required property int index
                x: index / (elementsSound.tickCount - 1) * (track.width - handleItem.width)
                   + handleItem.width / 2 - width / 2
                y: track.y + track.height + 4
                width: 2
                height: index % 5 === 0 ? 10 : 6
                color: index / (elementsSound.tickCount - 1) <= elementsSound.position
                       ? "#4169E1" : "#244DAD"
            }
        }
    }

    handle: Rectangle
    {
        id: handleItem
        x: elementsSound.visualPosition * (elementsSound.availableWidth - width)
        y: elementsSound.availableHeight / 2 - height / 2
        width: 16
        height: 16
        radius: 100
        color: elementsSound.pressed ? "#8A2BE2"
                                     : elementsSound.hovered ? "#FFFFFF" : "#D6E5FF"
        scale: elementsSound.pressed ? 1.2 : 1.0

        Behavior on color { ColorAnimation { duration: 120 } }
        Behavior on scale { NumberAnimation { duration: 100 } }
        Behavior on x { enabled: !elementsSound.pressed && elementsSound.availableWidth > 0; NumberAnimation { duration: 120 } }
    }
}

