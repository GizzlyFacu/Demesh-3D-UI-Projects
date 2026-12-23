import QtQuick
import QtQuick.Shapes
import com.demesh.themes
Item {
    id: root

    // Progreso normalizado de 0.0 a 1.0
    property real progress: 0.65
    property int strokeWidth: 8
    property color progressColor: "#3B82F6"
    property string labelText: Math.round(progress * 100) + "%"
    property color textColor: "#F9FAFB"

    implicitWidth: 56
    implicitHeight: 56

    readonly property real centerX: width / 2
    readonly property real centerY: height / 2
    readonly property real radius: Math.max(0, (Math.min(width, height) - strokeWidth) / 2)
    readonly property real clampedProgress: Math.max(0.0, Math.min(1.0, progress))

    Shape {
        anchors.fill: parent
        preferredRendererType: Shape.CurveRenderer

        // Anillo base (pista)
        ShapePath {
            strokeColor: Qt.darker(root.progressColor)
            strokeWidth: root.strokeWidth
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: root.centerX
                centerY: root.centerY
                radiusX: root.radius
                radiusY: root.radius
                startAngle: 0
                sweepAngle: 360
            }
        }
        // Arco de progreso (solo se dibuja si hay avance)
        ShapePath {
            strokeColor: root.progressColor
            strokeWidth: root.strokeWidth
            fillColor: "transparent"
            capStyle: ShapePath.RoundCap

            PathAngleArc {
                centerX: root.centerX
                centerY: root.centerY
                radiusX: root.radius
                radiusY: root.radius
                startAngle: -90
                sweepAngle: 360 * root.clampedProgress
            }
        }
    }

    Text {
        anchors.centerIn: parent
        text: root.labelText
        color: root.textColor
        font.family: Theme.font
        font.pixelSize: Math.max(11, Math.round(Math.min(root.width, root.height) * 0.2))
        font.bold: true
        font.weight: 300
    }
}
