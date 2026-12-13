import QtQuick
import QtQuick.Layouts
import AsyncLogFlow 1.0

Item
{
    id: main

    signal backClicked()

    Item
    {
        id: contentLayer
        anchors.fill: parent
        enabled: !(parametersMenu.isOpened && !settingMenu.isOpened && !clearPopup.isOpened && !paginationSettings.isOpened)

        AnimatedBackground
        {
            id: animatedBackground
            anchors.fill: parent
            z: 0
        }

        ColumnLayout
        {
            anchors.fill: parent
            anchors.margins: 5
            spacing: 5

            TopComponents
            {
                Layout.fillWidth: true
                Layout.preferredHeight: 50
                onOpenSetting: settingMenu.isOpened = true
            }

            HalfTopFirst
            {
                id: halfFirst
                Layout.fillWidth: true
                Layout.margins: 5
                z: 2
            }

            HalfTopSecond
            {
                id: halfSecond
                Layout.fillWidth: true
                Layout.preferredHeight: 70
                z: 2
            }

            MiddlePart
            {
                id: middlePart
                Layout.fillWidth: true
                Layout.fillHeight: true
                Layout.minimumHeight: 250
                z: 2
                onOpenMenu: parametersMenu.isOpened = true
            }

            BottomPart
            {
                Layout.fillWidth: true
                Layout.preferredHeight: 65
                z: 2
                onClearClicked: clearPopup.isOpened = true
                onOpenPaginationSettings: paginationSettings.isOpened = true
            }
        }

        CustomNotification
        {
            id: notification
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 24
            z: 2
        }
    }

    Blur
    {
        anchors.fill: parent
        visible: parametersMenu.isOpened || settingMenu.isOpened || clearPopup.isOpened || paginationSettings.isOpened
        z: 2
        sourceItem: contentLayer

        MouseArea
        {
            id: blur
            anchors.fill: parent
            hoverEnabled: true
            Component.onCompleted: CursorSetting.applyBaseCursor(blur)
        }
    }

    SettingMenu
    {
        id: settingMenu
        width: parent.width * 0.5
        height: parent.height * 0.5
        anchors.centerIn: parent
        z: 999
        onBackClicked: main.backClicked()
    }

    ParametersMenu
    {
        id: parametersMenu
        width: parent.width * 0.5
        height: parent.height * 0.5
        anchors.centerIn: parent
        z: 99
    }

    ClearPopup
    {
        id: clearPopup
        anchors.centerIn: parent
        z: 99
    }

    PaginationSetting
    {
        id: paginationSettings
        width: parent.width * 0.5
        height: parent.height * 0.5
        anchors.centerIn: parent
        z: 99
    }

    Connections
    {
        target: appController
        function onOperationStatus(message) {notification.show(message)}
    }
}