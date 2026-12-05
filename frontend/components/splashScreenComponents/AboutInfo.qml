import QtQuick

Column
{
    id: main
    spacing: 10
    Text
    {
        id: version
        text: "Version 0.1.0"
        font.pixelSize: 25
        color: "white"
        font.family: ThaleahFat.fat
        font.bold: true
    }
    Text
    {
        id: release
        text: "Release 2026-09-27"
        font.pixelSize: 18
        font.family: ThaleahFat.fat
        color: Qt.rgba(1, 1, 1, 0.75)
    }
    Rectangle
    {
        width: parent.width
        height: 1
        color: Qt.rgba(1, 1, 1, 0.15)
    }
    Text
    {
        id: secondDescription
        text: "Async LogFlow is a modern log analyzer\n" +
              "built for speed, flexibility and comfort\n" +
              "It helps you parse, search and analyze\n" +
              "logs from multiple sources with ease."
        font.pixelSize: 18
        font.family: ThaleahFat.fat
        color: Qt.rgba(1, 1, 1, 0.75)
        wrapMode: Text.WordWrap
    }
}
