import QtQuick
import QtQuick.Layouts
import AsyncLogFlow 1.0


Item
{
    id: main

    property var totalFigurePattern:
        [
        "000000111111000000",
        "000011000000110000",
        "000100000000001000",
        "001000000000000100",
        "010000000000000010",
        "010000000000000010",
        "010000000000000010",
        "011000000000000110",
        "010100000000001010",
        "010011000000110010",
        "010000111111000010",
        "010000000000000010",
        "001000000000000100",
        "010100000000001010",
        "010011000000110010",
        "010000111111000010",
        "010000000000000010",
        "001000000000000100",
        "000100000000001000",
        "000011000000110000",
        "000000111111000000"
    ]

    property var infoFigurePattern:
        [
        "00000001111110000000",
        "00000110000001100000",
        "00011000000000011000",
        "00100000011000000100",
        "01000000000000000010",
        "01000000011000000010",
        "10000000011000000001",
        "10000000011000000001",
        "10000000011000000001",
        "10000000011000000001",
        "01000000011000000010",
        "01000000000000000010",
        "00100000000000000100",
        "00011000000000011000",
        "00000110000001100000",
        "00000001111110000000"
    ]

    property var warningFigurePattern:
    [
        "00000000000100000000000",
        "00000000001010000000000",
        "00000000010001000000000",
        "00000000100100100000000",
        "00000001000100010000000",
        "00000010000100001000000",
        "00000100000100000100000",
        "00001000000100000010000",
        "00010000000000000001000",
        "00100000000100000000100",
        "01000000000000000000010",
        "11111111111111111111111"
    ]


    property var errorFigurePattern:
        [
        "00000001111110000000",
        "00000110000001100000",
        "00011000000000011000",
        "00100000000000000100",
        "01000000000000000010",
        "01000001000010000010",
        "10000000100100000001",
        "10000000011000000001",
        "10000000100100000001",
        "10000001000010000001",
        "01000000000000000010",
        "01000000000000000010",
        "00100000000000000100",
        "00011000000000011000",
        "00000110000001100000",
        "00000001111110000000"
    ]

    property int figureSize: 2
    property string textFont: ThaleahFat.fat
    property string countFont: ThaleahFat.fat
    property int textFontSize: 22
    property int countSize: 22
    property color countColor: "white"

    property int totalCount: appController.model.totalCount
    property int infoCount: appController.model.infoCount
    property int warningCount: appController.model.warningCount
    property int errorCount: appController.model.errorCount

    property var figures:
    [
        {figurePattern: totalFigurePattern, name: "TOTAL ENTRIES", count: main.totalCount, countFont: main.countFont, countSize: main.countSize, countColor: main.countColor, nameFont: main.textFont, nameFontSize: main.textFontSize, pixelSize: main.figureSize, pixelColor: "#1E90FF"},
        {figurePattern: infoFigurePattern, name: "INFO", count: main.infoCount, countSize: main.countSize, countFont: main.countFont, countColor: main.countColor, nameFont: main.textFont, nameFontSize: main.textFontSize, pixelSize: main.figureSize, pixelColor: "#00FFFF"},
        {figurePattern: warningFigurePattern, name: "WARNINGS", count: main.warningCount, countSize: main.countSize, countFont: main.countFont, countColor: main.countColor, nameFont: main.textFont, nameFontSize: main.textFontSize, pixelSize: main.figureSize, pixelColor: "#FFD700"},
        {figurePattern: errorFigurePattern, name: "ERRORS", count: main.errorCount, countSize: main.countSize, countFont: main.countFont, countColor: main.countColor, nameFont: main.textFont, nameFontSize: main.textFontSize, pixelSize: main.figureSize, pixelColor: "#DC143C"}
    ]

    function thicken(pattern)
    {
        var h = pattern.length
        var w = 0
        for(var i = 0; i < h; i++)
            w = Math.max(w, pattern[i].length)

        var grid = []
        for(var y = 0; y <= h; ++y)
            grid.push(new Array(w + 1).fill("0"))

        for(var r = 0; r < h; ++r)
            for(var c = 0; c < pattern[r].length; c++)
                if(pattern[r][c] === "1")
                {
                    grid[r][c] = "1"
                    grid[r][c + 1] = "1"
                    grid[r + 1][c] = "1"
                    grid[r + 1][c + 1] = "1"
                }
        return grid.map(function(row) {return row.join("")})
    }

    RowLayout
    {
        anchors.fill: parent
        anchors.margins: 5
        spacing: 20

        Repeater
        {
            model: main.figures

            delegate: PixelRectangle
            {
                required property var modelData
                Layout.fillWidth: true
                Layout.fillHeight: true

                RowLayout
                {
                    anchors.fill: parent
                    anchors.leftMargin: 20
                    spacing: 15

                    PixelSprite
                    {
                        pattern: modelData.figurePattern
                        pixelSize: modelData.pixelSize
                        firstPixelColor: modelData.pixelColor
                        Layout.fillWidth: false
                        Layout.preferredWidth: modelData.figurePattern[0].length * modelData.pixelSize
                        Layout.preferredHeight: modelData.figurePattern.length * modelData.pixelSize
                    }

                    Column
                    {
                        Layout.alignment: Qt.AlignVCenter
                        Layout.fillWidth: false

                        Text
                        {
                            text: modelData.name
                            font.family: modelData.nameFont
                            font.pixelSize: modelData.nameFontSize
                            color: modelData.pixelColor
                        }

                        Text
                        {
                            text: Number(modelData.count).toLocaleString(Qt.locale("en_US"), "f", 0)
                            font.pixelSize: modelData.countSize
                            font.family: modelData.countFont
                            color: modelData.countColor
                        }
                    }

                    Item{Layout.fillWidth: true}
                }
            }
        }
    }
}



