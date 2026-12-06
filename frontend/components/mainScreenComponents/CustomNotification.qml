import QtQuick
import QtMultimedia
import AsyncLogFlow 1.0

Item
{
    id: main
    property int startY: 0
    property int endY: -180

    visible: appController.useNotification
    implicitWidth: label.implicitWidth
    implicitHeight: label.implicitHeight

    function show(message)
    {
        label.text = message
        const isError = message.indexOf("❌") !== -1
        const isSucces =  message.indexOf("✅") !== -1
        label.color = isError ? "#FF5470" : isSucces ? "#55FF99" : "#D6E5FF"
        if(appController.useNotificationSounds)
        {
            if(isError)
                errorSound.play()
            else if(isSucces)
                succesSound.play()
        }
        floatAnimation.stop()
        holder.y = main.startY
        holder.opacity = 0
        floatAnimation.start()
    }

    Item
    {
        id: holder
        width: parent.width
        height: parent.height
        opacity: 0
        scale: 0.75
        y: main.startY

        Text
        {
            id: label
            anchors.centerIn: parent
            font.family: ThaleahFat.fat
            font.pixelSize: 16
            style: Text.Outline
            styleColor: "#000820"
        }
    }

    ParallelAnimation
    {
        id: floatAnimation
        NumberAnimation
        {
            target: holder
            property: "y"
            from: main.startY
            to: main.endY
            duration: 2500
            easing.type: Easing.InOutSine
        }
        SequentialAnimation
        {
            ParallelAnimation
            {
                NumberAnimation
                {
                    target: holder
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: 600
                    easing.type: Easing.OutBack
                }
                NumberAnimation
                {
                    target: holder
                    property: "scale"
                    from: 0.75
                    to: 1.0
                    duration: 600
                    easing.type: Easing.OutCubic
                }
            }
            NumberAnimation
            {
                target: holder
                property: "opacity"
                from: 1
                to: 0
                duration: 1200
                easing.type: Easing.OutCubic
            }
        }
    }

    SoundEffect
    {
        id: succesSound
        source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/notificationSounds/asyncflow_success.wav"
        volume: appController.notificationVolume
    }

    SoundEffect
    {
        id: errorSound
        source: "qrc:/qt/qml/AsyncLogFlow/resources/sounds/notificationSounds/asyncflow_error.wav"
        volume: appController.notificationVolume
    }
}
