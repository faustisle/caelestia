import "center"
import QtQuick
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property var lock
    readonly property real uiScale: Math.max(0.6, Math.min(1.6, height / 1080))

    Item {
        id: block

        anchors.left: parent.left
        anchors.leftMargin: parent.width * 0.33
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -parent.height * 0.02
        implicitWidth: clock.implicitWidth
        implicitHeight: clock.implicitHeight + Math.round(root.height * 0.03) + date.implicitHeight

        Clock {
            id: clock

            width: block.width
            uiScale: root.uiScale
        }

        StyledText {
            id: date

            y: clock.implicitHeight + Math.round(root.height * 0.03)
            width: block.width
            horizontalAlignment: Text.AlignHCenter

            text: Time.format("dddd, d MMMM")
            color: Colours.palette.m3onSurface
            font: Tokens.font.title.builders.medium.weight(Font.Bold).scale(1.1 * root.uiScale).build()
        }
    }
}
