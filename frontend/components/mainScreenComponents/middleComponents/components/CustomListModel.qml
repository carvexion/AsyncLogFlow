import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import AsyncLogFlow 1.0

Item
{
    id: main

    property var columns:
        [
        {title: " ", role: "number", w: 50},
        {title: "TIME", role: "timestamp", w: 150},
        {title: "LEVEL", role: "level", w: 100},
        {title: "SOURCE", role: "source", w: 200},
        {title: "MESSAGE", role: "message", w: -1}
    ]
    property int headerHeight: 30
    property int rowHeight: 28
    property var logModel: appController.proxyModel
    readonly property color lineColor: "#244DAD"
    readonly property color headerColor: "#000B35"
    readonly property color rowColor: "#00164F"
    readonly property color alternativeRowColor: "#00236B"

    function copyToClipboard(str)
    {
        clipHelper.text = str
        clipHelper.selectAll()
        clipHelper.copy()
    }

    TextEdit
    {
        id: clipHelper
        visible: false
    }

    PixelFigure
    {
        anchors.fill: parent
        pixelColor: "#000FFF"
        pixelSize: 2
    }

    ColumnLayout
    {
        anchors.fill: parent
        anchors.margins: 6
        spacing: 0

        Item
        {
            id: header
            Layout.fillWidth: true
            Layout.preferredHeight: main.headerHeight
            z: 2

            Rectangle
            {
                id: fill
                anchors.fill: parent
                color: "#00164F"
            }
            Rectangle
            {
                anchors.top: parent.bottom
                anchors.left: parent.left
                anchors.right: parent.right
                height: 2
                color: main.lineColor
            }

            RowLayout
            {
                anchors.fill: parent
                spacing: 0

                Repeater
                {
                    model: main.columns
                    delegate: Item
                    {
                        id: headerCell
                        required property var modelData
                        required property int index
                        Layout.preferredWidth: modelData.w < 0 ? 0 : modelData.w
                        Layout.fillHeight: true
                        Layout.fillWidth: modelData.w < 0

                        Text
                        {
                            anchors.fill: parent
                            anchors.leftMargin: 12
                            verticalAlignment: Text.AlignVCenter
                            horizontalAlignment: Text.AlignLeft
                            text: headerCell.modelData.title
                            color: "white"
                            font.family: ThaleahFat.fat
                            font.pixelSize: 25
                            elide: Text.ElideRight
                        }

                        Rectangle
                        {
                            anchors.top: parent.top
                            anchors.bottom: parent.bottom
                            anchors.right: parent.right
                            width: headerCell.index === main.columns.length - 1 ? 0 : 1
                            color: main.lineColor
                        }
                    }
                }
            }
        }

        ListView
        {
            id: logList
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 0
            interactive: true
            model: main.logModel
            boundsBehavior: Flickable.StopAtBounds
            ScrollBar.vertical: ScrollBar
            {
                id: vbar
                policy: ScrollBar.AsNeeded
                width: 10
                contentItem: Rectangle
                {
                    implicitWidth: 6
                    radius: 2
                    color: vbar.pressed ? "#8A2BE2" : "#244DAD"
                    scale: vbar.pressed ? 1.025 : 1.0
                    Behavior on color{ColorAnimation{duration: 150}}
                }
                background: Rectangle{color: "#000B35"}
                Component.onCompleted: CursorSetting.applyHoverCursor(vbar)
            }

            delegate: Rectangle
            {
                id: logRow
                required property int index
                required property string timestamp
                required property string level
                required property string source
                required property string message
                property bool hovered: rowArea.containsMouse

                width: logList.width
                height: main.rowHeight
                color: index % 2 === 0 ? main.rowColor : main.alternativeRowColor


                RowLayout
                {
                    anchors.fill: parent
                    spacing: 0

                    Repeater
                    {
                        model: main.columns
                        delegate: Item
                        {
                            id: cell
                            required property var modelData
                            required property int index
                            Layout.preferredWidth: modelData.w < 0 ? 0 : modelData.w
                            Layout.fillWidth: modelData.w < 0
                            Layout.fillHeight: true

                            Rectangle
                            {
                                visible: cell.modelData.role === "level"
                                width: 10
                                height: 10
                                radius: 100
                                anchors.left: parent.left
                                anchors.leftMargin: 12
                                anchors.verticalCenter: parent.verticalCenter
                                color: label.color
                            }

                            Item
                            {
                                id: textBox
                                anchors.fill: parent
                                anchors.leftMargin: cell.modelData.role === "level" ? 28 : 12
                                anchors.rightMargin: 6
                                clip: true

                                Text
                                {
                                    id: label
                                    readonly property real overflow: Math.max(0, metrics.width - textBox.width)
                                    readonly property bool scrolling: logRow.hovered && overflow > 0
                                    height: parent.height
                                    width: scrolling ? metrics.width : textBox.width
                                    elide: scrolling ? Text.ElideNone : Text.ElideRight
                                    verticalAlignment: Text.AlignVCenter
                                    text:
                                    {
                                        switch (cell.modelData.role)
                                        {
                                        case "number":
                                            return logRow.index + 1
                                        case "timestamp":
                                            return logRow.timestamp
                                        case "level":
                                            return logRow.level
                                        case "source":
                                            return logRow.source
                                        case "message":
                                            return logRow.message
                                        default:
                                            return ""
                                        }
                                    }
                                    color:
                                    {
                                        if(cell.modelData.role === "level")
                                        {
                                            switch (logRow.level.toUpperCase())
                                            {
                                            case "INFO":
                                                return "#55C8FF"
                                            case "WARN":
                                            case "WARNING":
                                                return "#FFC857"
                                            case "ERROR":
                                            case "FATAL":
                                                return "#FF5470"
                                            default:
                                                return "#D6E5FF"
                                            }
                                        }
                                        return "#D6E5FF"
                                    }

                                    font.family: JetBrainsMono.italic
                                    font.pixelSize: 12

                                    TextMetrics
                                    {
                                        id: metrics
                                        font: label.font
                                        text: label.text
                                    }

                                    SequentialAnimation
                                    {
                                        running: label.scrolling
                                        loops: Animation.Infinite

                                        PauseAnimation {duration: 400}
                                        NumberAnimation
                                        {
                                            target: label
                                            to: -label.overflow
                                            property: "x"
                                            duration: Math.max(300, label.overflow * 25)
                                            easing.type: Easing.InOutSine
                                        }
                                        PauseAnimation {duration: 600}
                                        NumberAnimation
                                        {
                                            target: label
                                            to: 0
                                            property: "x"
                                            duration: Math.max(300, label.overflow * 25)
                                            easing.type: Easing.InOutSine
                                        }
                                        onRunningChanged: if(!running) label.x = 0
                                    }
                                }
                            }

                            Rectangle
                            {
                                anchors.right: parent.right
                                anchors.top: parent.top
                                anchors.bottom: parent.bottom
                                width: cell.index === main.columns.length - 1 ? 0 : 1
                                color: main.lineColor
                            }
                        }
                    }
                }

                Rectangle
                {
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.bottom: parent.bottom
                    height: 1
                    color: "#163777"
                }

                Rectangle
                {
                    anchors.fill: parent
                    color: "white"
                    opacity: logRow.hovered ? 0.06 : 0
                    Behavior on opacity {NumberAnimation {duration: 120}}
                }

                Rectangle
                {
                    id: flash
                    anchors.fill: parent
                    color: "#4169E1"
                    opacity: 0
                    NumberAnimation on opacity
                    {
                        id: flashAnim
                        running: false
                        from: 0.55
                        to: 0
                        duration: 350
                    }
                }

                MouseArea
                {
                    id: rowArea
                    anchors.fill: parent
                    hoverEnabled: true
                    acceptedButtons: Qt.LeftButton
                    Component.onCompleted: CursorSetting.applyBaseCursor(rowArea)
                    onDoubleClicked:
                    {
                        main.copyToClipboard(
                                    logRow.timestamp + " [" + logRow.level + "] "
                                    + logRow.source + ": " + logRow.message)
                        flashAnim.restart()
                    }
                }
            }
        }
    }
}
