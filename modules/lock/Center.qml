import "center"
import QtQuick
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property var lock
    readonly property real uiScale: Math.max(0.6, Math.min(1.6, height / 1080))

    Column {
        anchors.left: parent.left
        anchors.leftMargin: parent.width * 0.33
        anchors.verticalCenter: parent.verticalCenter
        anchors.verticalCenterOffset: -parent.height * 0.04
        spacing: Math.round(parent.height * 0.035)

        Clock {
            uiScale: root.uiScale
        }

        StyledText {
            text: Time.format("dddd, d MMMM")
            color: Colours.palette.m3onSurface
            font: Tokens.font.title.builders.medium.weight(Font.Bold).scale(1.5 * root.uiScale).build()
        }
    }
}
