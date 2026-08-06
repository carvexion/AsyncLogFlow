import QtQuick

SequentialAnimation
{
    property string targetFirst: ""

    property string propertyFirst: ""

    property string targetSecond: ""

    property string propertySecond: ""

    property strin script: ""

    ParallelAnimation
    {
        NumberAnimation
        {
            target: targetFirst

            property: propertyFirst

            from: 0
            to: 1

            duration: 700
        }

        NumberAnimation
        {
            target: targetSecond

            property: propertySecond

            from: 0.9
            to: 1

            duration: 700

            easing.type: Easing.InQuad
        }
    }

    ScriptAction
    {
        script:
        {
            script: script
        }
    }
}
