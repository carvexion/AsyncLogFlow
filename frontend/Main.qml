import QtQuick
import QtQuick.Controls
import QtQuick.Window
import AsyncLogFlow 1.0

ApplicationWindow
{
    id: mainWindow

    property int fadeDuration: 500
    property int closeDuration: 350
    property int windowMinimumWidth: 1000
    property int windowMinimumHeight: 700
    property bool exitConfirmed: false

    Component.onCompleted: CursorSetting.applyBaseCursor(mainWindow.contentItem)

    onClosing: function(close)
    {
        if(exitConfirmed)
        {
            close.accepted = true

            return
        }

        close.accepted = false

        if(typeof stack.currentItem.showExitPopup === "function")
        {
            stack.currentItem.showExitPopup()
        }
        else
        {
            closeAnimation.start()
        }
    }

    Component
    {
        id: splashScreenComponent
        SplashScreen{enabled: fadeRect.opacity === 0; onChangeScreen: mainTransition.start()}
    }

    Component
    {
        id: mainScreenComponent
        MainScreen {onBackClicked: splashTransition.start()}
    }

    width: Screen.width * 0.74
    height: Screen.height * 0.7

    minimumWidth: mainWindow.windowMinimumWidth
    minimumHeight: mainWindow.windowMinimumHeight

    visible: true
    title: "Async Log Analyzer"

    StackView
    {
        id: stack
        anchors.fill: parent
        initialItem: appController.showSplashOnce ? splashScreenComponent : mainScreenComponent
        focus: true
        pushEnter: Transition {}
        pushExit: Transition {}
        Component.onCompleted:
        {
            if(appController.showSplashOnce)
                appController.setShowSplashOnce()

        }
    }

    Rectangle
    {
        id: fadeRect
        color: "black"
        opacity: 0
        anchors.fill: parent
        z: 100
    }

    SequentialAnimation
    {
        id: mainTransition

        NumberAnimation
        {
            target: fadeRect
            property: "opacity"
            from: 0
            to: 1
            duration: mainWindow.fadeDuration
            easing.type: Easing.InOutQuad
        }

        ScriptAction{script: stack.push(mainScreenComponent)}

        NumberAnimation
        {
            target: fadeRect
            property: "opacity"
            from: 1
            to: 0
            duration: mainWindow.fadeDuration
            easing.type: Easing.InCubic
        }
    }

    SequentialAnimation
    {
        id: splashTransition

        NumberAnimation
        {
            target: fadeRect
            property: "opacity"
            from: 0
            to: 1
            duration: mainWindow.fadeDuration
            easing.type: Easing.InOutQuad
        }

        ScriptAction{script: stack.push(splashScreenComponent)}

        NumberAnimation
        {
            target: fadeRect
            property: "opacity"
            from: 1
            to: 0
            duration: mainWindow.fadeDuration
            easing.type: Easing.InCubic
        }
    }

    Connections
    {
        target: stack.currentItem
        ignoreUnknownSignals: true

        function onStartClicked()
        {
            screenTransition.start()
        }
        function onExitAccepted()
        {
            closeAnimation.start()
        }
    }

    SequentialAnimation
    {
        id: closeAnimation

        NumberAnimation
        {
            target: mainWindow
            property: "opacity"
            from: 1
            to: 0
            duration: mainWindow.closeDuration
            easing.type: Easing.InOutQuad
        }

        ScriptAction
        {
            script:
            {
                mainWindow.exitConfirmed = true
                Qt.quit()
            }
        }
    }
}




