import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs

Item {
    id: root

    Layout.fillWidth: true

    property alias selectedPath: textField.text

    property int fieldHeight: 60

    property int minimumFieldWidth: 750

    FileDialog
    {
        id: fileDialog

        nameFilters: ["Log files (*.log *.txt *.csv *.json *.xml)"]

        onAccepted:
        {
            textField.text = fileDialog.selectedFile
        }
    }

    RowLayout
    {
        anchors.fill: parent
        spacing: 10


        TextField
        {
            id: textField

            placeholderText: "Path to log file..."

            placeholderTextColor: "#7A7A7A"

            Layout.fillWidth: true
            Layout.minimumWidth: minimumFieldWidth

            Layout.preferredHeight: fieldHeight

            font.bold: true

            color: "black"

            font.pixelSize: 24

            horizontalAlignment: TextInput.AlignLeft

            verticalAlignment: TextInput.AlignVCenter

            background: Rectangle
            {
                radius: 15
                border.color: "black"
                border.width: 3
                color: "white"
            }

            onAccepted:
            {
                if(text.trim().length > 0)
                    appController.startProcessing(textField.text)
            }
        }

        ActionButton
        {
            buttonText: "Browse"

            onClicked:
            {
                fileDialog.open()
            }
        }
    }
}

