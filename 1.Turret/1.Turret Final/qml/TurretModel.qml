import QtQuick
import QtQuick3D

Node {
    id: node
    /*
      DESBLOQUEAR ESTO si voy a usar sliders
    property alias bordeMin:customMaterial.uBordeMin
    property alias bordeMax:customMaterial.uBordeMax
    property alias intensity:customMaterial.uIntensity
    */

    /*
    CustomMaterial {
        id:customMaterial
        shadingMode: CustomMaterial.Shaded
        //vertexShader: "qrc:/Demesh/UI/assets/gizmaterial.vert"
        fragmentShader: "shaders/gizmaterial.frag"
        property real uBordeMin:0.15
        property real uBordeMax:0.45
        property real uIntensity:1
    }
    */
    CustomMaterial {
        id:customMaterial
        shadingMode: CustomMaterial.Unshaded
        vertexShader: "shaders/gizmaterial2.vert"
        fragmentShader: "shaders/gizmaterial2.frag"
        //property real uBordeMin:0.15
        //property real uBordeMax:0.45
        //property real uIntensity:1
    }
    // Nodes:
    Node {
        id: sketchfab_model
        objectName: "Sketchfab_model"
        position: Qt.vector3d(0, -5.35766e-30, 2.41287e-14)
        rotation: Qt.quaternion(0.707107, -0.707107, 0, 0)
        Node {
            id: c6db6b31d8554d15b06a08a7b036190f_fbx
            objectName: "c6db6b31d8554d15b06a08a7b036190f.fbx"
            rotation: Qt.quaternion(0.707107, 0.707107, 0, 0)
            Node {
                id: rootNode
                objectName: "RootNode"
                Node {
                    id: base
                    objectName: "Base"
                    rotation: Qt.quaternion(0.707107, -0.707107, 0, 0)
                    Model {
                        id: base_01___Default_0
                        objectName: "Base_01 - Default_0"
                        source: "meshes/base_01___Default_0_mesh.mesh"
                        materials: [
                            customMaterial
                        ]
                    }
                }
            }
        }
    }

    // Animations:
}
