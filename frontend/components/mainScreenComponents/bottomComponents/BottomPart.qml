import QtQuick
import QtQuick.Layouts
import AsyncLogFlow 1.0

Item
{
    id: main
    signal clearClicked()
    signal openPaginationSettings()

    PixelRectangle
    {
        anchors.fill: parent
        pixelColor: "#000FFF"
        pixelSize: 2


        RowLayout
        {
            anchors.fill: parent
            anchors.leftMargin: 10
            anchors.rightMargin: 10
            spacing: 10

            Row
            {
                Layout.fillWidth: false
                Layout.fillHeight: false
                Layout.alignment: Qt.AlignVCenter
                spacing: 10
                FigureAndProgresBar
                {
                }
                Rectangle
                {
                    width: 1
                    height: 40
                    color: "white"
                    opacity: 0.3
                }
            }

            Row
            {
                Layout.fillWidth: false
                Layout.fillHeight: false
                Layout.leftMargin: -6
                spacing: 10
                visible: appController.processing
                Text
                {
                    text: appController.parsedCount.toLocaleString(Qt.locale("en_US"), "f", 0)
                          + " / "
                          + appController.totalCount.toLocaleString(Qt.locale("en_US"), "f", 0)
                    font.family: JetBrainsMono.italic
                    font.pixelSize: 12
                    color: "white"
                    anchors.verticalCenter: parent.verticalCenter
                }
                Rectangle
                {
                    width: 1
                    height: 40
                    color: "white"
                    opacity: 0.3
                }
            }

            ElapsedAndCancel
            {
                Layout.fillWidth: false
                Layout.fillHeight: false
                Layout.alignment: Qt.AlignVCenter
                visible: appController.processing
            }

            PageScroll
            {

            }

            RowLayout
            {
                Layout.preferredWidth: 300
                Layout.preferredHeight: 40
                Layout.alignment: Qt.AlignRight | Qt.AlignVCenter
                spacing: 10
                Rectangle
                {
                    width: 1
                    height: 40
                    color: "white"
                    opacity: 0.3
                }
                ExportAndClear
                {
                    Layout.preferredWidth: 300
                    Layout.preferredHeight: 40
                    onClearClicked: main.clearClicked()
                }
            }
        }
    }
}
