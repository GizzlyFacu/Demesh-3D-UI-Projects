import QtQuick
import com.demesh.themes
Rectangle{
    id:root
    property real beatValue: 0.0
    property alias colorAlarm: alarm.color
    property alias texts: title2.text

    height: 34; width: 34;
    color:"gray"
    radius: width/2
    Rectangle{
        anchors.centerIn: parent
        height: 36; width: 36;
        color:Theme.floatInputs
        radius: width/2
    }
    Rectangle{
        id:alarm
        anchors.centerIn: parent
        height: 24; width: 24;
        color:Theme.green
        radius: width/2
        border{
            color:Theme.white
            width: 2
        }
    }
    Text{
        id:title2
        anchors.centerIn: parent
        text:"1"
        color:Theme.background
        font{
            family: Theme.font
            weight: 700
            pixelSize: 10
        }
        verticalAlignment: Text.AlignVCenter
    }
    Rectangle{
        id:grayCircle
        anchors.centerIn: parent
        height: 164; width: 164;
        color:"gray"
        radius: width/2
        opacity:0.2+root.beatValue
        z:0
    }

    SequentialAnimation {
        id:animation
            loops: Animation.Infinite
            running: true

            // Primer golpe (sístole): sube rápido a 0.2 y baja
            NumberAnimation {
                target: root
                property: "beatValue"
                to: 0.2
                duration: 110
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: root
                property: "beatValue"
                to: 0.0
                duration: 130
                easing.type: Easing.InCubic
            }

            // Segundo golpe más suave (diástole): sube a 0.12 y baja
            NumberAnimation {
                target: root
                property: "beatValue"
                to: 0.12
                duration: 95
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: root
                property: "beatValue"
                to: 0.0
                duration: 140
                easing.type: Easing.InQuad
            }

            // Pausa entre latidos (~60 bpm si el ciclo total ronda los 1000 ms)
            PauseAnimation {
                duration: 526*4
            }
        }
}
