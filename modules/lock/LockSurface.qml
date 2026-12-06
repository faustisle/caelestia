pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell.Wayland
import Caelestia.Config
import Caelestia.Multimedia
import Caelestia.State
import qs.components
import qs.services

WlSessionLockSurface {
    id: root

    required property WlSessionLock lock
    required property Pam pam

    readonly property alias unlocking: unlockAnim.running

    contentItem.Config.screen: screen.name
    contentItem.Tokens.screen: screen.name

    color: "transparent"

    Connections {
        function onUnlock(): void {
            unlockAnim.start();
        }

        target: root.lock
    }

    SequentialAnimation {
        id: unlockAnim

        ParallelAnimation {
            Anim {
                target: content
                property: "opacity"
                to: 0
                type: Anim.StandardSmall
            }
            Anim {
                target: content
                property: "scale"
                to: 1.02
            }
            Anim {
                target: background
                property: "opacity"
                to: 0
                type: Anim.StandardLarge
            }
        }
        PropertyAction {
            target: root.lock
            property: "locked"
            value: false
        }
    }

    ParallelAnimation {
        id: initAnim

        running: true

        Anim {
            target: background
            property: "opacity"
            to: 1
            type: Anim.StandardLarge
        }
        Anim {
            target: content
            property: "opacity"
            to: 1
            type: Anim.StandardLarge
        }
        Anim {
            target: content
            property: "scale"
            to: 1
        }
    }

    Item {
        id: background

        anchors.fill: parent
        opacity: 0

        Loader {
            anchors.fill: parent
            sourceComponent: Config.lock.useWallpaper ? wallpaperBackground : screencopyBackground
        }

        // The right half repeats the background at a fraction of the resolution and
        // blurs it, so the split costs a small texture instead of a second full-size
        // blur pass.
        Item {
            id: rightPanel

            anchors.right: parent.right
            anchors.top: parent.top
            width: parent.width / 2
            height: parent.height
            clip: true

            layer.enabled: true
            layer.smooth: true
            layer.format: ShaderEffectSource.RGBA16F
            layer.textureSize: Qt.size(Math.max(1, Math.round(width * 0.5)), Math.max(1, Math.round(height * 0.5)))
            layer.effect: MultiEffect {
                autoPaddingEnabled: false
                blurEnabled: true
                blur: 1
                blurMax: 40
                blurMultiplier: 1
            }

            Loader {
                x: -rightPanel.width
                width: background.width
                height: background.height

                sourceComponent: Config.lock.useWallpaper ? wallpaperBackground : screencopyBackground
            }
        }

        Rectangle {
            anchors.fill: rightPanel
            color: Colours.palette.m3scrim
            opacity: 0.45
        }
    }

    Item {
        id: content

        anchors.fill: parent
        opacity: 0
        scale: 0.98

        Content {
            anchors.fill: parent
            visible: Config.lock.enabled
            lock: root
        }
    }

    Component {
        id: screencopyBackground

        ScreencopyView {
            captureSource: root.screen
        }
    }

    Component {
        id: wallpaperBackground

        Visual {
            source: Wallpapers.current
            playing: PersistentState.wallpaperPlaying
        }
    }
}
