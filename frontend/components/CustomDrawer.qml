import QtQuick
import QtQuick.Controls

Drawer
{
   id: drawer
   width: 200
   height: parent.height

   property string appVersion: "1.0"

   background: Rectangle
   {
      color: "#111827"
   }
   Column
   {
      anchors.fill: parent

      anchors.margins: 20

      spacing: 20

      Label
      {
         text: "Menu"

         color: "white"

         font.weight: Font.DemiBold

         font.pixelSize: 30
      }

      ActionButton
      {
         buttonText: "📖 Instructions"

         onClicked:
         {
            drawer.close()

            popup.showInfo(350, 220,
                           "Instructions",
                           "1. Select the log file.\n"
                           + "2. Click Parsing.\n"
                           + "3. Wait until parsing finishes.\n"
                           + "4. Search or export logs."
                           )
         }
      }

      ActionButton
      {
         buttonText: "👤 About author"

         onClicked:
         {
            drawer.close()

            popup.showInfo(600,250,
                           "About author",
                           "Hi, I'm Zero.\n"
                           + "I am 18 years old and I am a junior software engineer.\n"
                           + "My stack:\n"
                           + "C++/ Qt/ SQL/ QML/ CMake/ GLSL.\n"
                           + "This is my first serious and large-scale project,"
                           + "which I plan to improve in the future."
                           )
         }
      }

      ActionButton
      {
         buttonText: "➤ Telegram"

         onClicked:
         {
            drawer.close()

            Qt.openUrlExternally(
                     Qt.url( "https://t.me/zerocodist")
                     )
         }
      }

      ActionButton
      {
         buttonText: "💻 GitHub"

         onClicked:
         {
            drawer.close()

            Qt.openUrlExternally(
                     Qt.url("https://github.com/Zerocodist")
                     )
         }
      }

      ActionButton
      {
         buttonText: "ℹ Version"

         onClicked:
         {
            drawer.close()

            popup.showInfo(500,180,
                                       "Version 1.0",
                     "This is the initial release of Async Log Analyzer."
               + "More features and improvements are planned for Version 2.0."
                           )
         }
      }
   }

   Column
   {
      anchors.bottom: parent.bottom
      anchors.horizontalCenter: parent.horizontalCenter
      anchors.bottomMargin: 15

      spacing: 2

      Label
      {
         text: "Async Log Analyzer"
         color: "#E5E7EB"
         font.weight: Font.DemiBold
      }

      Label
      {
         text: "Version " + appVersion
         color: "#E5E7EB"
         font.weight: Font.DemiBold
         font.pixelSize: 12
      }

      Label
      {
         text: "© 2026 Zero"
         color: "#E5E7EB"
         font.weight: Font.DemiBold
         font.pixelSize: 11

      }
   }
}
