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

            StyledRect {
                Layout.alignment: Qt.AlignHCenter

                implicitWidth: greeting.implicitWidth + Tokens.padding.large * 2 * root.uiScale
                implicitHeight: greeting.implicitHeight + Tokens.padding.medium * 2 * root.uiScale
                radius: Tokens.rounding.full
                color: Colours.tPalette.m3surfaceContainer
                border.width: Theme.borderWidth
                border.color: Theme.borderColour

                RowLayout {
                    id: greeting

                    anchors.centerIn: parent
                    spacing: Tokens.spacing.small * root.uiScale

                    MaterialIcon {
                        text: "waving_hand"
                        color: Colours.palette.m3primary
                        fontStyle: Tokens.font.icon.builders.medium.scale(root.uiScale * 1.4).build()
                    }

                    StyledText {
                        text: Tr.tr("Hiya, %1").arg(root.userName)
                        color: Colours.palette.m3onSurface
                        font: Tokens.font.body.builders.medium.scale(root.uiScale * 1.4).build()
                    }
                }
            }

            Item {
                Layout.preferredHeight: Tokens.spacing.extraLargeIncreased * root.uiScale
                Layout.preferredWidth: 1
            }

            StyledText {
                Layout.alignment: Qt.AlignHCenter

                text: root.userName
                color: Colours.palette.m3onSurface
                font: Tokens.font.title.builders.medium.weight(Font.Bold).scale(1.15 * root.uiScale).build()
            }

            PasswordInput {
                Layout.alignment: Qt.AlignHCenter
                Layout.preferredWidth: root.fieldWidth

                centerScale: root.uiScale * 1.35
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
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.bottom: parent.bottom
            anchors.bottomMargin: Math.round(Tokens.padding.large * root.uiScale)

            uiScale: root.uiScale * 1.35
        }
    }
}
