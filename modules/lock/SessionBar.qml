pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Layouts
import Quickshell
import Caelestia.Config
import Caelestia.Services
import qs.components
import qs.components.controls
import qs.services

StyledRect {
    id: root

    required property real uiScale

    readonly property var actions: [
        {
            id: "logout",
            icon: Config.session.icons.logout,
            command: Config.session.commands.logout
        },
        {
            id: "shutdown",
            icon: Config.session.icons.shutdown,
            command: Config.session.commands.shutdown
        },
        {
            id: "hibernate",
            icon: Config.session.icons.hibernate,
            command: Config.session.commands.hibernate
        },
        {
            id: "reboot",
            icon: Config.session.icons.reboot,
            command: Config.session.commands.reboot
        }
    ]

    implicitWidth: row.implicitWidth + Tokens.padding.small * 2 * root.uiScale
    implicitHeight: row.implicitHeight + Tokens.padding.small * 2 * root.uiScale
    radius: Tokens.rounding.full
    color: "transparent"

    RowLayout {
        id: row

        anchors.centerIn: parent
        spacing: Tokens.spacing.medium * root.uiScale

        Repeater {
            model: root.actions

            Item {
                id: button

                required property var modelData

                readonly property bool danger: modelData.id === "shutdown"

                implicitWidth: Math.round(icon.implicitHeight + Tokens.padding.medium * 2 * root.uiScale)
                implicitHeight: implicitWidth

                StateLayer {
                    anchors.fill: parent
                    radius: Tokens.rounding.full
                    color: button.danger ? Colours.palette.m3error : Colours.palette.m3onSurface
                    hoverEnabled: false
                    cursorShape: Qt.PointingHandCursor
                    onClicked: {
                        if (!SessionManager.exec(button.modelData.command))
                            Quickshell.execDetached(button.modelData.command);
                    }
                }

                MaterialIcon {
                    id: icon

                    anchors.centerIn: parent
                    text: button.modelData.icon
                    color: button.danger ? Colours.palette.m3error : Colours.palette.m3onSurfaceVariant
                    fontStyle: Tokens.font.icon.builders.medium.scale(root.uiScale * 1.35).build()
                }
            }
        }
    }
}
