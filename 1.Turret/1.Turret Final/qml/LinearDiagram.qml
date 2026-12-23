import QtQuick

Item {
    id: root

    property real progress: 0.65          // 0.0 a 1.0
    property color progressColor: "#3B82F6"
    property real cornerRadius: height / 2
    property bool showLabel: true

    readonly property real clampedProgress: Math.max(0.0, Math.min(1.0, progress))

    implicitWidth: 240
    implicitHeight: 10

    // Pista base
    Rectangle {
        id: track
        anchors.fill: parent
        radius: root.cornerRadius
        color: Qt.darker(root.progressColor)
    }

    // Barra de progreso
    Rectangle {
        id: fillBar
        height: parent.height
        width: parent.width * root.clampedProgress
        radius: root.cornerRadius
        color: root.progressColor

        Behavior on width {
            NumberAnimation {
                duration: 180
                easing.type: Easing.OutCubic
            }
        }
    }

    /*
    Text {
        visible: root.showLabel
        anchors.left: track.right
        anchors.leftMargin: 10
        anchors.verticalCenter: track.verticalCenter
        text: Math.round(root.clampedProgress * 100) + "%"
        color: "#F9FAFB"
        font.pixelSize: 12
        font.bold: true
    }
    */
}
