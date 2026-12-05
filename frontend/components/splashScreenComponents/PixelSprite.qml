import QtQuick 2.15

Item
{
    id: main

    property var pattern: []
    property int pixelSize: 4
    property color firstPixelColor: "white"
    property color secondPixelColor: "black"
    property color thirdPixelColor: "purple"
    property color fourthPixelColor: "gray"

    implicitWidth: (pattern.length > 0 ? pattern[0].length : 0) * pixelSize
    implicitHeight: pattern.length * pixelSize

    Repeater
    {
        model: main.pattern.length * (main.pattern.length > 0 ? main.pattern[0].length : 0)

        Rectangle
        {
            property int cols: main.pattern.length > 0 ? main.pattern[0].length : 0
            property int row: Math.floor(index / cols)
            property int col: index % cols

            visible: main.pattern[row] !== undefined
                    && main.pattern[row][col] !== "0"

            x: col * main.pixelSize
            y: row * main.pixelSize

            width: main.pixelSize
            height: main.pixelSize

            color:
            {
                switch (main.pattern[row][col])
                {
                case "1":
                    return main.firstPixelColor

                case "2":
                    return main.secondPixelColor

                case "3":
                    return main.thirdPixelColor

                case "4":
                    return main.fourthPixelColor

                default:
                    return "transparent"
                }
            }

            antialiasing: false
        }
    }
}
