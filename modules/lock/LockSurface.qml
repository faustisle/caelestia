pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell.Wayland
import Caelestia.Config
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

        // The inner layer blurs the whole wallpaper. The outer layer then
        // darkens the right half and dithers it at the final 8-bit output, so
        // the dark gradient can no longer band.
        Item {
            anchors.fill: parent

            layer.enabled: true
            layer.smooth: true
            layer.format: ShaderEffectSource.RGBA16F
            layer.effect: ShaderEffect {
                property variant source
                property real amount: 0.85
                property real dim: 0.12

                fragmentShader: Qt.resolvedUrl("lock-dither.frag.qsb")
            }

            Item {
                anchors.fill: parent

                layer.enabled: true
                layer.smooth: true
                layer.format: ShaderEffectSource.RGBA16F
                layer.effect: MultiEffect {
                    autoPaddingEnabled: false
                    blurEnabled: true
                    blur: 1
                    blurMax: 64
                    blurMultiplier: 1
                }

                Loader {
                    anchors.fill: parent
                    sourceComponent: Config.lock.useWallpaper ? wallpaperBackground : screencopyBackground
                }
            }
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

        Image {
            anchors.fill: parent

            source: Wallpapers.current
            sourceSize.width: root.screen?.width ?? 1920
            sourceSize.height: root.screen?.height ?? 1080
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
        }
    }
}
