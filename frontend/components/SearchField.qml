import QtQuick
import QtQuick.Controls

TextField
{
    id: textField

    property bool opened: false

    opacity: opened ? 1 : 0

    placeholderText: "Search..."

    height: opened ? 40 : 0

    clip: true

    font.bold: true

    placeholderTextColor: "#7A7A7A"

    scale: opened ? 1 : 0.97

    color: "black"

    font.pixelSize: 24

    background: Rectangle
    {
        radius: 15
        border.color: Qt.rgba(0.2, 0.7, 1, 0.5)
        border.width: 3
        color: "white"
    }

    onTextChanged:
    {
        appController.searchLogs(textField.text)
    }

    function showIf(isEnabled)
    {
        opened = isEnabled

        if(isEnabled)
        {
            forceActiveFocus()
        }
        else
        {
            clear()
            appController.searchLogs("")
        }
    }

    Behavior on opacity
    {
        NumberAnimation
        {
            duration: 250
            easing.type: Easing.OutCubic
        }
    }

    Behavior on scale
    {
        NumberAnimation
        {
            duration: 250
            easing.type: Easing.OutCubic
        }
    }
}

