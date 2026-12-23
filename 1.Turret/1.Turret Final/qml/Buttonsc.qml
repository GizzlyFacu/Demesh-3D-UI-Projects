import QtQuick
import com.demesh.themes
Rectangle{
    id:root
    property alias colorAlarm:miniRect.color
    property alias colorBackground:root.color

    property alias texts:title.text
    property alias minitexts:title2.text
    color:Theme.background
    height: 42; width: 169;
    border{
        color: Theme.white
        width: 1
    }
    radius: 10

    Rectangle{
        id:miniRect
        color:Theme.green
        height: 30; width: 36;
        anchors.verticalCenter: parent.verticalCenter
        anchors.left:parent.left
        anchors.leftMargin: 5
        Text{
            id:title2
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: parent.horizontalCenter
            text:"01"
            color:Theme.background
            font{
                family: Theme.font
                weight: 300
                pixelSize: Theme.fontPixelSizeTitles
            }
            verticalAlignment: Text.AlignVCenter
        }
    }

    Text{
        id:title
        anchors.verticalCenter: parent.verticalCenter
        anchors.left: miniRect.right
        anchors.leftMargin: 7
        width: parent.width
        height:35
        text:"RCWS - 01"
        color:Theme.white
        font{
            family: Theme.font
            weight: 300
            pixelSize: Theme.fontPixelSizeTitles
        }
        verticalAlignment: Text.AlignVCenter

    }
}
