import QtQuick
import com.demesh.themes
import QtQuick.Controls.Basic
Item{
    id:root
    //width: 557;
    property string titlePrincipal: "RCWS - 01"
    property color colorPrincipal: Theme.green
    property real valor1: 0.79
    property real valor2: 0.16
    property real valor3: 0.05
    property string liveVideoGIF: "../design/recording1.gif"
    Rectangle{
        id:background
        color:Theme.floatInputs
        anchors.fill: parent
    }
    Rectangle{
        id:title1
        anchors{
            right: parent.right
            rightMargin: 14
            left: parent.left
            leftMargin: 14
            top:parent.top
            topMargin: 11
        }
        height: 31;
        color:Theme.background
        Button{
            id:steamLogo
            anchors.left: parent.left
            width: parent.height
            height: parent.height
            anchors.verticalCenter: parent.verticalCenter
            display: AbstractButton.IconOnly
            icon{
                source:"../design/logoSteam.svg"
                color:root.colorPrincipal
                height: parent.height
                width: parent.width
            }
            background: Rectangle{
                color:"transparent"
            }

        }

        Text{
            id:titleText
            anchors.verticalCenter: parent.verticalCenter
            anchors.left: steamLogo.right
            anchors.leftMargin: 4
            text:root.titlePrincipal
            color:Theme.white
            font{
                family: Theme.font
                weight: 300
                pixelSize: 24
            }
            verticalAlignment: Text.AlignLeft
        }
    }
    Column{
        id:graphics
        anchors.right: parent.right
        anchors.rightMargin: 14
        anchors.top: title1.bottom
        anchors.topMargin: 17
        spacing: 18
        Rectangle{
            id:title2
            height: 24; width: 188;
            color:Theme.background

            Text{
                id:titleText2
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 4
                text:"STATUS"
                color:Theme.white
                font{
                    family: Theme.font
                    weight: 300
                    pixelSize: 14
                }
                verticalAlignment: Text.AlignLeft
            }
        }
        Item{
            id:graphicsN1
            height: 56;width: 188;
            CircularDiagram{
                id:circleDiagram
                progressColor:Theme.green
                progress: root.valor1
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
            }
            Column{
                anchors.left: circleDiagram.right
                anchors.leftMargin:7
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 10
                spacing: 19

                LinearDiagram{
                    progressColor:Theme.green
                    progress:root.valor1-0.1
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
                LinearDiagram{
                    progress:root.valor1+0.03
                    progressColor:Theme.green
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
            }
        }
        Item{
            id:graphicsN2
            height: 56;width: 188;
            CircularDiagram{
                id:circleDiagram2
                progressColor:Theme.highlighted
                progress: root.valor2
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
            }
            Column{
                anchors.left: circleDiagram2.right
                anchors.leftMargin:7
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 10
                spacing: 19

                LinearDiagram{
                    progressColor:Theme.highlighted
                    progress:root.valor2+0.2
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
                LinearDiagram{
                    progress:root.valor2+0.08
                    progressColor:Theme.highlighted
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
            }
        }
        Item{
            id:graphicsN3
            height: 56;width: 188;
            CircularDiagram{
                id:circleDiagram3
                progressColor:Theme.red
                progress: root.valor3
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
            }
            Column{
                anchors.left: circleDiagram3.right
                anchors.leftMargin:7
                anchors.right: parent.right
                anchors.top: parent.top
                anchors.topMargin: 10
                spacing: 19

                LinearDiagram{
                    progressColor:Theme.red
                    progress:root.valor3+0.05
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
                LinearDiagram{
                    progress:root.valor3+0.10
                    progressColor:Theme.red
                    anchors.left: parent.left
                    anchors.right: parent.right
                }
            }
        }
    }

    Turret3D{
        id:view3D

        anchors.left: parent.left
        anchors.leftMargin: 14
        anchors.top: title1.bottom
        anchors.right: graphics.left
        height: graphics.implicitHeight+18
    }

    Column{
        id:liveVideo
        width: 187
        spacing: 27
        anchors.top:view3D.bottom
        anchors.topMargin: 30
        anchors.left: parent.left
        anchors.leftMargin: 14
        Rectangle{
            id:titlev
            anchors{
                right: parent.right
                left: parent.left
            }
            height: 24;
            color:Theme.background
            Rectangle{
                id:redDot
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 10

                color:"red"
                height: 6
                width: 6
                radius:height/2
            }

            Text{
                id:titleTextv
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: redDot.right
                anchors.leftMargin: 8
                text:"LIVE CONTROL"
                color:Theme.white
                font{
                    family: Theme.font
                    weight: 300
                    pixelSize: 14
                }
                verticalAlignment: Text.AlignLeft
            }
        }
        AnimatedImage {
            id: image
            anchors{
                right: parent.right
                left: parent.left
            }
            height: 82
            source: root.liveVideoGIF
        }
    }
    Column{
        id:graphicsData
        width: 187
        spacing: 27
        anchors.top:view3D.bottom
        anchors.topMargin: 30
        anchors.left: liveVideo.right
        anchors.leftMargin: 14
        anchors.right: parent.right
        anchors.rightMargin: 14
        Rectangle{
            id:titlec
            anchors{
                right: parent.right
                left: parent.left
            }
            height: 24;
            color:Theme.background
            Text{
                id:titleTextc
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: 4
                text:"DETECTION SCREEN DIAG 1.3"
                color:Theme.white
                font{
                    family: Theme.font
                    weight: 300
                    pixelSize: 14
                }
                verticalAlignment: Text.AlignLeft
            }
        }
        Image {
            id: images
            source: "../design/GraphicsData.png"
        }
    }
}
