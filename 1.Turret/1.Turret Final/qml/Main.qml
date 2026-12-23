import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import QtQuick3D
import QtQuick3D.Helpers
import com.demesh.themes
Window {
    width: 874
    height: 546
    visible: true
    title: qsTr("RWCS Control")
    MainControl{
        id:mainControl
        anchors.fill: parent
    }


    Column{
        spacing: 5
        anchors{
            left:mainControl.left
            leftMargin: 22
            bottom:mainControl.bottom
            bottomMargin: 45
        }

        Buttonsc{
            id:buttons
            colorAlarm: mouseArea1.containsMouse?Qt.lighter(Theme.green):Theme.green
            texts: "RCWS - 01"
            minitexts: "01"
            MouseArea{
                id:mouseArea1
                anchors.fill:parent
                hoverEnabled: true
                onClicked:{ stack.visible=true; stack.currentIndex=0;}
                onPressed: { buttons.colorBackground=Qt.lighter(Theme.background);
                buttons2.colorBackground=Theme.background;
                }
            }
        }
        Buttonsc{
            id:buttons2
            colorAlarm: mouseArea2.containsMouse?Qt.lighter(Theme.highlighted):Theme.highlighted
            texts:"RCWS - 02"
            minitexts: "02"
            MouseArea{
                id:mouseArea2
                anchors.fill:parent
                hoverEnabled: true
                onClicked:{ stack.visible=true; stack.currentIndex=1;}
                onPressed: { buttons2.colorBackground=Qt.lighter(Theme.background);
                buttons.colorBackground=Theme.background;
                }
            }

        }
        Buttonsc{
            id:buttons3
            colorAlarm: Theme.highlighted
            texts:"RCWS - 03"
            minitexts: "03"
        }
        Buttonsc{
            id:buttons4
            colorAlarm: Theme.highlighted
            texts:"RCWS - 04"
            minitexts: "04"
        }
    }
    SentryCircle{
        id:sentry1
        x:235
        y:228
        DragHandler{
            onGrabChanged: console.log(sentry1.x," ", sentry1.y)
        }
    }
    SentryCircle{
        id:sentry2
        colorAlarm: Theme.highlighted
        texts:"2"

        x:427
        y:421
        DragHandler{
            onGrabChanged: console.log(sentry2.x," ", sentry2.y)
        }
    }
    SentryCircle{
        id:sentry3
        colorAlarm: Theme.highlighted
        texts:"3"
        x:538
        y:250
        DragHandler{
            onGrabChanged: console.log(sentry3.x," ", sentry3.y)
        }
    }
    SentryCircle{
        id:sentry4
        colorAlarm: Theme.highlighted
        texts:"4"
        x:396
        y:171
        DragHandler{
            onGrabChanged: console.log(sentry4.x," ", sentry4.y)
        }
    }


    StackLayout{
        id:stack
        anchors.top: mainControl.top
        anchors.topMargin: 50
        anchors.right: mainControl.right
        anchors.bottom: mainControl.bottom
        width: 557;
        visible:false
        TurretConfig{
            id:turretConfig
        }
        TurretConfig{
            id:turretConfig2
            titlePrincipal:"RCWS - 02"
            colorPrincipal:Theme.highlighted
            valor1:0.70
            valor2:0.20
            valor3:0.08
            liveVideoGIF: "../design/recording2.gif"
        }
    }

}
