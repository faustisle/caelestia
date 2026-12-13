import "center"
import QtQuick
import QtQuick.Layouts
import Quickshell
import Caelestia.Config
import Caelestia.I18n
import qs.components
import qs.components.controls
import qs.services

Item {
    id: root

    required property var lock

    readonly property real uiScale: Math.max(0.6, Math.min(1.6, height / 1080))
    readonly property string userName: Quickshell.env("USER") ?? ""
    readonly property real fieldWidth: Math.round(360 * root.uiScale)

    Center {
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        width: parent.width / 2

        lock: root.lock
    }

    Item {
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        width: parent.width / 2

        ColumnLayout {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.verticalCenter: parent.verticalCenter
            anchors.verticalCenterOffset: -parent.height * 0.02
            spacing: Tokens.spacing.medium * root.uiScale

            StyledText {
                Layout.alignment: Qt.AlignHCenter

                text: root.userName
                color: Colours.palette.m3onSurface
                font: Tokens.font.title.builders.medium.weight(Font.Bold).scale(root.uiScale).build()
            }

            PasswordInput {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: root.fieldWidth

                centerScale: root.uiScale * 1.15
                centerWidth: Math.round(root.fieldWidth / 0.8)
                placeholderText: Tr.tr("Password")
                lock: root.lock
            }

            StateMessage {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: Math.round(root.fieldWidth * 1.25)

                pam: root.lock.pam
            }
        }

        SessionBar {
            id: sessionBar

            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: Math.round(Tokens.padding.large * root.uiScale)

            uiScale: root.uiScale * 1.1
        }
    }
}
