import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    Layout.fillWidth: true
    Layout.fillHeight: true

    ListView
    {
        cacheBuffer: 1000

        boundsBehavior: Flickable.StopAtBounds

        reuseItems: true

        anchors.fill: parent

        model: appController ? appController.proxyModel : null

        delegate: LogDelegate
        {
        }

        clip: true

        spacing: 10

        ScrollBar.vertical:
            ScrollBar
        {
            active: true

            width: 8

            background: Rectangle
            {
                color: "#1F2937"
                radius: 4
            }

            contentItem:
            Rectangle
            {
                color: "#6366F1"
                radius: 4
            }

            policy: ScrollBar.AlwaysOn
        }
    }
}
