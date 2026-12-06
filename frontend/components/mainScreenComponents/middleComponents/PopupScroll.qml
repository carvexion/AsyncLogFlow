import QtQuick
import QtQuick.Controls
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: mainRow.implicitWidth
    implicitHeight: mainRow.implicitHeight

    signal clicked()
    property bool hovered: mouseArea.containsMouse
    property bool pressed: mouseArea.pressed
    property bool backward: false
    property string page: ""


    Row
    {
        id: mainRow
        anchors.centerIn: parent
        layoutDirection: main.backward ? Qt.RightToLeft : Qt.LeftToRight
        spacing: 20

        Text
        {
            id: page
            text: main.page
            font.family: ThaleahFat.fat
            font.pixelSize: 50
            color: "white"
            anchors.verticalCenter: parent.verticalCenter
        }

        PixelSprite
        {
            id: swipeSprite
            pixelSize: 3
            firstPixelColor: main.hovered ? "white" : "gray"
            anchors.verticalCenter: parent.verticalCenter
            scale: main.pressed ? 0.9 : main.hovered ? 1.15 : 1.0
            Behavior on firstPixelColor{ColorAnimation{duration: 150}}
            Behavior on scale{NumberAnimation{duration: main.pressed ? 100 : 150; easing.type: Easing.OutCubic}}
            pattern:
                [
                "00000111",
                "00001110",
                "00011100",
                "00111000",
                "01110000",
                "11100000",
                "01110000",
                "00111000",
                "00011100",
                "00001110",
                "00000111"
            ]
            transform: Scale
            {
                origin.x: swipeSprite.width / 2
                origin.y: swipeSprite.height / 2
                xScale: main.backward ? 1 : -1
                yScale: 1
            }
            MouseArea
            {
                id: mouseArea
                anchors.fill: parent
                hoverEnabled: true
                Component.onCompleted: CursorSetting.applyHoverCursor(mouseArea)
                onClicked: main.clicked()
            }
        }
    }
}
