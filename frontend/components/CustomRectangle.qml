import QtQuick

Rectangle
{
    property int recWidth: 150
    property int recHeight: 70


    width: recWidth
    height: recHeight

    radius: 10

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
