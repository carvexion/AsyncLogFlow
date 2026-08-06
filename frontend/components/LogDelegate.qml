import QtQuick
import QtQuick.Controls
import QtQuick.Layouts


Item {
    width: ListView.view ? ListView.view.width : 0
    height: 60

    Rectangle
    {
        anchors.fill: parent
        radius: 14

        gradient: Gradient
        {
            GradientStop
            {
                position: 0.0

                color: Qt.rgba(0.15, 0.25, 0.4, 0.45)
            }

            GradientStop
            {
                position: 1.0

                color: Qt.rgba(0.05, 0.08, 0.15, 0.6)
            }
        }

        border.color: Qt.rgba(0.2, 0.7, 1, 0.5)
        border.width: 1
    }

    RowLayout
    {
        anchors.fill: parent
        anchors.margins: 10
        spacing: 20

        Text
        {
            text: timestamp
            Layout.preferredWidth: 180
            color: LogStyle.primaryText
            font.pixelSize: LogStyle.fontSize
            font.bold: LogStyle.fontBold
        }

        Text
        {
            text: level
            Layout.preferredWidth: 80
            color: LogStyle.primaryText
            font.pixelSize: LogStyle.fontSize
            font.bold: LogStyle.fontBold
        }

        Text
        {
            text: message
            Layout.fillWidth: true
            color: LogStyle.primaryText
            font.pixelSize: LogStyle.fontSize
            font.bold: LogStyle.fontBold
            wrapMode: Text.NoWrap
            elide: Text.ElideRight
        }
    }
}
