import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs
import AsyncLogAnalyzer

Item {
   id: root

   property bool parsingStart: false

   property int progressHideDelay: 700

   signal exitAccepted()

   function showExitPopup()
   {
      exitPopup.showPopup()
   }

   AnimatedBackground
   {
      id: mainBackground
   }

   Shortcut
   {
      sequence: "Escape"

      onActivated:
      {
         if(exitPopup.visible)
            exitPopup.hidePopup()

         else if(confirmPopup.visible)
            confirmPopup.hidePopup()

         else if(popup.visible)
            popup.hidePopup()

         else
            exitPopup.showPopup()
      }
   }

   ActionButton
   {
      buttonText: "☰"

      buttonWidth: 90
      buttonHeight: 45

      anchors.left: parent.left
      anchors.top: parent.top

      anchors.margins: 10

      z: 10

      onClicked:
      {
         drawer.open()
      }
   }

   CustomDrawer
   {
      id: drawer
      z: 10
   }

   ColumnLayout
   {
      id: mainLayout

      anchors.fill: parent
      anchors.margins: 10
      spacing: 10

      Item{Layout.preferredHeight: 50}

      FileSelector
      {
         id: fileSelector
         Layout.preferredHeight: 100
      }

      SearchField
      {
         id: searchField

         Layout.preferredWidth: 500

         Layout.alignment: Qt.AlignHCenter
      }

      CustomProgressBar
      {
         id: progressBar

         Layout.fillWidth: true
         Layout.preferredHeight: 40

         opacity: root.parsingStart ? 1 : 0
         visible: root.parsingStart

         Behavior on opacity
         {
            NumberAnimation
            {
               duration: 250
            }
         }
      }
      Rectangle
      {
         Layout.fillWidth: true
         Layout.fillHeight: true

         radius: 16

         color: "#10151E"

         border.color: "#2B3440"

         LogList
         {
            id: logList

            anchors.fill: parent

            anchors.margins: 8
         }
      }

      PageScroll
      {
         id: pageScroll

         Layout.alignment: Qt.AlignHCenter
      }

      RowLayout
      {
         spacing: 10

         ActionButton
         {
            id: starProcessing

            buttonWidth: 120

            buttonText: "Parsing"

            onClicked:
            {
               if(fileSelector.selectedPath.length > 0)
               {
                  appController.startProcessing(fileSelector.selectedPath)
                  root.parsingStart = true
               }
            }
         }

         ActionButton
         {
            id: clearAllLogs

            buttonWidth: 120

            buttonText: "Clear logs"

            onClicked:
            {
               appController.clearLogs()
            }
         }

         ActionButton
         {
            id: clearDatabase

            buttonWidth: 160

            buttonText: "Clear Database"

            onClicked:
            {
               confirmPopup.showPopup()
            }
         }

         ActionButton
         {
            id: exportCsv

            buttonWidth: 140

            buttonText: "Export Csv"

            onClicked:
            {
               customSaveDialog.open()
            }
         }

         ActionButton
         {
            id: loadLogs

            buttonWidth: 140

            buttonText: "Load logs"

            onClicked:
            {
               if(paginationCheckBox.checked)
               {
                  appController.loadLogsByPage(pagination.limit, pagination.offset)
               }
               else
               {
                  appController.loadLogs()
               }
            }
         }

         CustomRectangle
         {

            Column
            {
               spacing: 10
               anchors.centerIn: parent

               CustomCheckBox
               {
                  id: searchCheckBox

                  boxText: "Search"

                  onToggled: function(checked)
                  {
                     searchField.showIf(checked)
                  }
               }

               CustomCheckBox
               {
                  id: paginationCheckBox

                  boxText: "Pagination"

                  onToggled: function(checked)
                  {
                     pagination.showIf(checked)

                     pageScroll.showIf(checked)
                  }
               }
            }
         }

         CustomFileDialog
         {
            id: customSaveDialog

            fileMode: FileDialog.SaveFile

            nameFilters:
                [
               "CSV files (*.csv)"
            ]

            onAccepted:
            {
               appController.exportCsv(selectedFile)
            }
         }
      }
   }

   PaginationPanel
   {
      id: pagination

      anchors.bottom: parent.bottom
      anchors.right: parent.right

      anchors.bottomMargin: 77
      anchors.rightMargin: 290
   }

   Notification
   {
      id: notification
      anchors.top: parent.top
      anchors.topMargin: 50
   }

   InfoPopup
   {
      id: popup
      z: 1000
   }

   ConfirmDialog
   {
      id: confirmPopup
      z:100

      onAccepted:
      {
         appController.clearDatabase()
         confirmPopup.hidePopup()
      }
   }

   ExitPopup
   {
      id: exitPopup
      z: 2000

      onAccepted:
      {
         root.exitAccepted()
      }
   }

   Timer
   {
      id: hideTimer
      interval: root.progressHideDelay
      repeat: false

      onTriggered:
      {
         root.parsingStart = false
      }
   }

   Connections
   {
      target: appController

      function onProcessingFinished(success)
      {
         hideTimer.start()
      }
   }
}
