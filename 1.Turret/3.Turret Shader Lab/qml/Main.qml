import QtQuick
import QtQuick.Controls.Basic
import QtQuick3D
import QtQuick3D.Helpers

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")
    View3D {
        anchors.fill: parent
        environment: SceneEnvironment {
            antialiasingMode: SceneEnvironment.MSAA
            tonemapMode: SceneEnvironment.TonemapModeFilmic
            backgroundMode: SceneEnvironment.Color
            clearColor: "black"//"#D9D8D7"
            effects: effect
        }


        Node {
            id: originNode
            eulerRotation.x: -25
            PerspectiveCamera {
                id: cameraNode
                z: 300
            }

            DirectionalLight{

            }

        }
        Scene{
            id:objeto
        }

        OrbitCameraController {
            acceptedButtons: Qt.MiddleButton
            origin: originNode
            camera: cameraNode
        }
        OriginGizmo {
            targetNode: cameraNode
            anchors.top: parent.top
            anchors.right: parent.right
            width: 100
            height: 100
        }
        Effect{
            id: effect
            property real uBorderMin:0.15
            property real uBorderMax:0.45
            passes: Pass {
                shaders: Shader {
                    id:shaderOne
                    stage: Shader.Fragment
                    shader: "assets/effect.frag"

                }
            }
        }
    }
    Column{
        Slider {
            id:sliderIntensity
            from: 0.1
            value: 0.1
            to: 1
            onValueChanged: effect.uBorderMin = sliderIntensity.value
        }
        Slider {
            id:sliderIntensity2
            from: 0.1
            value: 0.45
            to: 1
            onValueChanged: effect.uBorderMax = sliderIntensity2.value
        }
        Slider {
            id:sliderIntensity3
            from: 1
            value: 1
            to: 20
            onValueChanged: objeto.intensity = sliderIntensity3.value
        }
    }


}
