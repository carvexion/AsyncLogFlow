import QtQuick

import QtQuick

SequentialAnimation
{
    property string target: ""

    property string property: " "

    ParallelAnimation
    {
        NumberAnimation
        {
            target: target

            property: property

            from: 0.9
            to: 1

            duration: 700
        }

        NumberAnimation
        {
            target: target

            property: property

            from: 0
            to: 1

            duration: 700

            easing.type: Easing.OutBack
        }
    }
}

