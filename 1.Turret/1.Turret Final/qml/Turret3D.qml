import QtQuick
import QtQuick.Controls.Basic
import QtQuick3D
import QtQuick3D.Helpers
import com.demesh.themes
View3D {
    environment: SceneEnvironment {
        antialiasingMode: SceneEnvironment.MSAA
        tonemapMode: SceneEnvironment.TonemapModeNone
        backgroundMode: SceneEnvironment.Color
        effects: effect
        clearColor: Qt.rgba(0,0,0,0)
    }

    Node {
        id: originNode
        eulerRotation.x: 0//-25
        OrthographicCamera{
            id: cameraNode
            property real size:0.7
            horizontalMagnification: cameraNode.size
            verticalMagnification: cameraNode.size
            z: 500
        }

        NumberAnimation {
            id:animation
            target: originNode
            property: "eulerRotation.y"
            from: 0
            to: 360
            duration: 8000
            loops: Animation.Infinite
            running: true
        }

    }
    Node{
        TurretModel{
            id:object
        }
        y:-120
    }

    OrbitCameraController {
        id:cameraController
        acceptedButtons: Qt.MiddleButton
        origin: originNode
        camera: cameraNode
        onFocusChanged: animation.stop()
    }

    Effect{
        id: effect
        //property real uBorderMin:0.15
        //property real uBorderMax:0.45
        passes: Pass {
            shaders: Shader {
                id:shaderOne
                stage: Shader.Fragment
                shader: "shaders/effect.frag"

            }
        }
    }
}
