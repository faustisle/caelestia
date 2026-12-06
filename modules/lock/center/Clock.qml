pragma ComponentBehavior: Bound

import QtQuick
import Caelestia.Config
import qs.components
import qs.services

Item {
    id: root

    required property real uiScale

    readonly property font digitFont: Tokens.font.headline.builders.large.scale(6.5 * root.uiScale).weight(Font.Bold).build()
    readonly property real gap: Math.round(hourMetrics.tightBoundingRect.height * 0.18)

    function topOff(metrics: TextMetrics): real {
        return metrics.tightBoundingRect.y - metrics.boundingRect.y;
    }

    implicitWidth: Math.max(hourMetrics.tightBoundingRect.width, minuteMetrics.tightBoundingRect.width)
    implicitHeight: hourMetrics.tightBoundingRect.height + root.gap + minuteMetrics.tightBoundingRect.height

    StyledText {
        id: hours

        anchors.horizontalCenter: parent.horizontalCenter
        y: -root.topOff(hourMetrics)

        text: Time.hourStr
        color: Colours.palette.m3onSurface
        font: root.digitFont

        TextMetrics {
            id: hourMetrics

            text: hours.text
            font: hours.font
        }
    }

    StyledText {
        id: minutes

        anchors.horizontalCenter: parent.horizontalCenter
        y: hourMetrics.tightBoundingRect.height + root.gap - root.topOff(minuteMetrics)

        text: Time.minuteStr
        color: Colours.palette.m3primary
        font: root.digitFont

        TextMetrics {
            id: minuteMetrics

            text: minutes.text
            font: minutes.font
        }
    }
}
