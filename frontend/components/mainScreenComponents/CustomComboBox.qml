import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Controls
import AsyncLogFlow 1.0

ComboBox
{
    id: main
    Component.onCompleted: CursorSetting.applyBaseCursor(main)

    property color pixelColor: "#000FFF"
    property int pixelSize: 1
    property var pattern: [
        "00011111",
        "0010000",
        "1000000",
        "1000000"
    ]

    property var corners:
    [
        {x: "left", y: "top", flipX: false, flipY: false},
        {x: "right", y: "top", flipX: true, flipY: false},
        {x: "left", y: "bottom", flipX: false, flipY: true},
        {x: "right", y: "bottom", flipX: true, flipY: true}
    ]

    readonly property int cornerW: pattern[0].length * pixelSize
    readonly property int cornerH: pattern.length * pixelSize
    property color fieldColor: "#1a1a1a"
    property color fieldHoverColor: "#222c52"
    property color listColor: "#141414"
    property color textColor: "white"
    property color itemTextColor: "white"
    property color itemHoverTextColor: "#00FFFF"
    property color itemHoverColor: "#304169E1"
    property color separatorColor: "#554169E1"
    property int animDuration: 180
    property bool expanded: false

    indicator: Item
    {
        width: 20
        height: 20
        anchors.right: parent.right
        anchors.rightMargin: 15
        anchors.verticalCenter: parent.verticalCenter

        PixelSprite
        {
            id: arrowDown
            anchors.centerIn: parent
            pixelSize: 2
            firstPixelColor: "white"
            pattern:
                [
                "100000001",
                "010000010",
                "001000100",
                "000101000",
                "000010000"
            ]
            opacity: main.expanded ? 0 : 1
            Behavior on opacity{NumberAnimation{duration: 150; easing.type: Easing.OutCubic}}
        }

        PixelSprite
        {
            id: arrowUp
            anchors.centerIn: parent
            pixelSize: 2
            firstPixelColor: "white"
            pattern:
            [
                "000010000",
                "000101000",
                "001000100",
                "010000010",
                "100000001"
            ]
            opacity: main.expanded ? 1 : 0
            Behavior on opacity{NumberAnimation{duration: 150; easing.type: Easing.OutCubic}}
        }
    }

    contentItem: Text
    {
        id: label
        property string shownText: ""
        text: shownText
        font.family: JetBrainsMono.italic
        font.pixelSize: 18
        color: main.textColor
        anchors.left: parent.left
        verticalAlignment: Text.AlignVCenter
        leftPadding: main.cornerW + 5
        rightPadding: main.cornerW + 10
        transform: Translate{id: shift}
        Component.onCompleted: shownText = main.displayText

        Connections
        {
            target: main
            function onDisplayTextChanged() {swapAnimation.restart()}
        }

        SequentialAnimation
        {
            id: swapAnimation

            ParallelAnimation
            {
                NumberAnimation
                {
                    target: label
                    property: "opacity"
                    to: 0
                    duration: main.animDuration / 2
                }
                NumberAnimation
                {
                    target: shift
                    property: "y"
                    to: -6
                    duration: main.animDuration / 2
                }
            }

            ScriptAction
            {
                script:
                {
                    label.shownText = main.displayText
                    shift.y = 6
                }
            }

            ParallelAnimation
            {
                NumberAnimation
                {
                    target: label
                    property: "opacity"
                    to: 1
                    duration: main.animDuration / 2
                }
                NumberAnimation
                {
                    target: shift
                    property: "y"
                    to: 0
                    duration: main.animDuration / 2
                    easing.type: Easing.OutCubic
                }
            }
        }
    }

    background: PixelBorder
    {
        pixelColor: main.pixelColor
        pixelSize: main.pixelSize
        pattern: main.pattern
        cornerW: main.cornerW
        cornerH: main.cornerH
        fillColor: "transparent"
    }

    delegate: ItemDelegate
    {
        id: itemDelegate
        required property var modelData
        required property int index
        width: ListView.view ? ListView.view.width : main.width
        height: 40
        highlighted: main.highlightedIndex === index
        leftPadding: main.cornerW + 15
        rightPadding: main.cornerW + 15

        contentItem: Text
        {
            text: typeof itemDelegate.modelData === "string"
            ? itemDelegate.modelData
            : itemDelegate.modelData.name
            color: itemDelegate.highlighted ? main.itemHoverTextColor : main.itemTextColor
            font.family: JetBrainsMono.italic
            font.pixelSize: 14
            elide: Text.ElideRight
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            Behavior on color{ColorAnimation{duration: 100}}
            Connections
            {
                target: main
                function onModelChanged() {label.shownText = main.displayText}
                function onDisplayTextChanged() {swapAnimation.restart()}
            }
        }

        background: Item
        {
            Rectangle
            {
                id: itemRec
                anchors.fill: parent
                color: itemDelegate.highlighted
                       ? main.itemHoverColor
                       : Qt.rgba(main.itemHoverColor.r, main.itemHoverColor.g, main.itemHoverColor.b, 0)
                Behavior on color{ColorAnimation{duration: 100}}
                Component.onCompleted: CursorSetting.applyHoverCursor(itemRec)
            }

            Rectangle
            {
                id: separator
                visible: itemDelegate.index < main.count - 1
                height: 1
                color: main.separatorColor
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.bottom: parent.bottom
            }
        }
    }

    popup: Popup
    {
        id: popupRoot
        y: main.height
        width: main.width
        leftPadding: main.pixelSize
        rightPadding: main.pixelSize
        bottomPadding: main.cornerH
        topPadding: 0
        implicitHeight: Math.min(contentItem.implicitHeight + topPadding + bottomPadding, 240)
        clip: true
        onAboutToShow: main.expanded = true
        onAboutToHide: main.expanded = false

        enter: Transition
        {
            NumberAnimation
            {
                property: "height"
                from: 0
                to: popupRoot.implicitHeight
                duration: main.animDuration
                easing.type: Easing.OutCubic
            }
        }

        exit: Transition
        {
            NumberAnimation
            {
                property: "height"
                to: 0
                duration: main.animDuration
                easing.type: Easing.InCubic
            }
        }

        contentItem: ListView
        {
            clip: true
            implicitHeight: contentHeight
            model: main.popup.visible ? main.delegateModel : null
            currentIndex: main.highlightedIndex
            ScrollIndicator.vertical: ScrollIndicator {}
        }

        background: PixelBorder
        {
            pixelColor: main.pixelColor
            pixelSize: main.pixelSize
            pattern: main.pattern
            cornerW: main.cornerW
            cornerH: main.cornerH
            fillColor: main.listColor
            roundTop: false
            topLine: false
        }
    }

    component PixelBorder: Item
    {
        id: borderRoot
        property color pixelColor
        property int pixelSize
        property var pattern
        property int cornerW
        property int cornerH
        property color fillColor: "#1a1a1a"
        property bool roundTop: true
        property bool roundBottom: true
        property bool topLine: true
        property bool bottomLine: true

        Rectangle
        {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.leftMargin: borderRoot.pixelSize
            anchors.rightMargin: borderRoot.pixelSize
            anchors.topMargin: borderRoot.topLine ? borderRoot.pixelSize : 0
            anchors.bottomMargin: borderRoot.bottomLine ? borderRoot.pixelSize : 0
            color: borderRoot.fillColor
            Behavior on color{ColorAnimation{duration: 120}}
        }

        Repeater
        {
            model: main.corners
            delegate: PixelSprite
            {
                id: firstSprite
                required property var modelData
                visible: modelData.y === "top" ? borderRoot.roundTop : borderRoot.roundBottom
                firstPixelColor: borderRoot.pixelColor
                pixelSize: borderRoot.pixelSize
                pattern: borderRoot.pattern
                anchors.left: modelData.x === "left"
                              ? parent.left
                              : undefined
                anchors.right: modelData.x === "right"
                               ? parent.right
                               : undefined
                anchors.top: modelData.y === "top"
                             ? parent.top
                             : undefined
                anchors.bottom: modelData.y === "bottom"
                                ? parent.bottom
                                : undefined
                transform: Scale
                {
                    origin.x: firstSprite.width / 2
                    origin.y: firstSprite.height / 2
                    xScale: modelData.flipX ? -1 : 1
                    yScale: modelData.flipY ? -1 : 1
                }
            }
        }


        Rectangle
        {
            visible: borderRoot.topLine
            color: borderRoot.pixelColor
            height: borderRoot.pixelSize
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: borderRoot.roundTop ? borderRoot.cornerW : 0
            anchors.rightMargin: borderRoot.roundTop ? borderRoot.cornerW : 0
        }

        Rectangle
        {
            visible: borderRoot.bottomLine
            color: borderRoot.pixelColor
            height: borderRoot.pixelSize
            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: borderRoot.roundBottom ? borderRoot.cornerW : 0
            anchors.rightMargin: borderRoot.roundBottom ? borderRoot.cornerW : 0
        }


        Rectangle
        {
            color: borderRoot.pixelColor
            width: borderRoot.pixelSize
            anchors.left: parent.left
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.topMargin: borderRoot.roundTop ? borderRoot.cornerH : 0
            anchors.bottomMargin: borderRoot.roundBottom ? borderRoot.cornerH : 0
        }

        Rectangle
        {
            color: borderRoot.pixelColor
            width: borderRoot.pixelSize
            anchors.right: parent.right
            anchors.top: parent.top
            anchors.bottom: parent.bottom
            anchors.topMargin: borderRoot.roundTop ? borderRoot.cornerH : 0
            anchors.bottomMargin: borderRoot.roundBottom ? borderRoot.cornerH : 0
        }
    }
}
