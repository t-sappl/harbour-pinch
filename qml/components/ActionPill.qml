import QtQuick 2.0
import Sailfish.Silica 1.0

// The app's button: an outlined pill (as in Sailwave). The stock Silica
// button is wide and grey and looks like a text field.
BackgroundItem {
    id: pill

    property string text

    width: Math.min(label.implicitWidth + 2 * Theme.paddingLarge,
                    Screen.width - 2 * Theme.horizontalPageMargin)
    height: Theme.itemSizeExtraSmall
    opacity: enabled ? 1.0 : Theme.opacityLow

    Rectangle {
        anchors.centerIn: parent
        width: parent.width
        height: Theme.itemSizeExtraSmall * 0.8
        radius: height / 2
        color: pill.highlighted ? Theme.rgba(Theme.highlightColor, 0.15) : "transparent"
        border.width: 2
        border.color: Theme.rgba(Theme.highlightColor, pill.highlighted ? 0.9 : 0.55)
    }

    Label {
        id: label
        anchors.centerIn: parent
        width: Math.min(implicitWidth, pill.width - 2 * Theme.paddingLarge)
        truncationMode: TruncationMode.Fade
        font.pixelSize: Theme.fontSizeExtraSmall
        color: Theme.primaryColor
        text: pill.text
    }
}
