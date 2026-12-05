import QtQuick
import AsyncLogFlow 1.0

Item
{
    id: main
    implicitWidth: 30
    implicitHeight: 30

    property bool checked: true
    signal clicked()

    PixelFigure
    {
        id: checkBox
        pixelSize: 2
        pixelColor: "#9370DB"
        anchors.fill: parent

        PixelSprite
        {
            id: enableIcon
            anchors.centerIn: parent
            pixelSize: 2
            firstPixelColor: "#00FF00"
            visible: true
            opacity: 1
            scale: 1
            pattern:
            [
                "000000001",
                "000000010",
                "000000100",
                "100001000",
                "010010000",
                "001100000",
                "000000000"
            ]

            states: [
                State {
                    name: "enabled"
                    when: !main.checked

                    PropertyChanges {
                        target: enableIcon
                        opacity: 0
                        visible: false
                        scale: 0.8
                    }
                }
            ]

            transitions: [
                Transition {
                    from: "*"; to: "*"
                    ParallelAnimation {
                        NumberAnimation {
                            properties: "opacity,scale"
                            duration: 150
                            easing.type: Easing.OutCubic
                        }
                    }
                }

            ]
        }


        MouseArea
        {
            id: check
            anchors.fill: parent
            hoverEnabled: true
            Component.onCompleted: CursorSetting.applyHoverCursor(check)
            onClicked: main.clicked()
        }
    }
}
