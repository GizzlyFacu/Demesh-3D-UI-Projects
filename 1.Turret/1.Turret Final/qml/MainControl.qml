import QtQuick
import DemeshBasic
import QtQuick.Controls.Basic
import com.demesh.themes
Rectangle{
    id:root
    Image {
        id: img
        anchors.fill: parent
        source: "../design/eqlGRID.png"
    }
    Rectangle{
        id:bar
        width: parent.width; height: 50;
        color: Theme.floatInputs
        Button{
            id:positionLogo
            anchors.left: parent.left
            anchors.leftMargin: 10
            width: 30
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            display: AbstractButton.IconOnly
            icon{
                source:"../design/logoPosition.svg"
                color:Theme.white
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
            anchors.left: positionLogo.right
            anchors.leftMargin: 4
            text:"FOB Kestrel-04"
            color:Theme.white
            font{
                family: "IBM Plex Sans"
                weight: 200
                pixelSize: 28
            }
            verticalAlignment: Text.AlignLeft
        }
        Button{
            id:batteryLogo
            anchors.right: parent.right
            anchors.rightMargin: 10
            width: 30
            height: 30
            anchors.verticalCenter: parent.verticalCenter
            display: AbstractButton.IconOnly
            icon{
                source:"../design/logoBattery.svg"
                color:Theme.white
                height: parent.height
                width: parent.width
            }
            background: Rectangle{
                color:"transparent"
            }
        }
        Button{
            id:wifiLogo
            anchors.right: batteryLogo.left
            anchors.rightMargin: 61
            width: 35
            height: 35
            anchors.verticalCenter: parent.verticalCenter
            display: AbstractButton.IconOnly
            icon{
                source:"../design/logoWifi.svg"
                color:Theme.white
                height: parent.height
                width: parent.width
            }
            background: Rectangle{
                color:"transparent"
            }
        }
    }
    Rectangle{
        id:bar2
        anchors.top: bar.bottom
        width: parent.width; height: 25;
        color: Theme.floatInputs
        opacity: 0.5
    }
}
