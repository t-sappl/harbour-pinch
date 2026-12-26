import QtQuick 2.0
import Sailfish.Silica 1.0
import "../components"

Page {
    id: page

    readonly property string repository: "https://github.com/t-sappl/harbour-pinch"

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + 2 * Theme.paddingLarge

        Column {
            id: column

            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader { title: qsTr("About") }

            Image {
                anchors.horizontalCenter: parent.horizontalCenter
                source: "/usr/share/icons/hicolor/172x172/apps/harbour-pinch.png"
                width: Theme.iconSizeExtraLarge
                height: width
                sourceSize.width: width
                sourceSize.height: height
            }

            Label {
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: Theme.fontSizeExtraLarge
                color: Theme.highlightColor
                text: "Pinch"
            }

            Label {
                anchors.horizontalCenter: parent.horizontalCenter
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryHighlightColor
                text: qsTr("Version %1").arg(appVersion)
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                horizontalAlignment: Text.AlignHCenter
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.primaryColor
                text: qsTr("Noise control for Nothing earbuds. Unofficial app, not affiliated with Nothing Technology.")
            }

            SectionHeader { text: qsTr("License and source code") }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryHighlightColor
                text: "\u00a9 2026 Thomas Sappl. "
                      + qsTr("Free software under the GNU General Public License, version 3 or later.")
            }

            Flow {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                spacing: Theme.paddingMedium

                ActionPill {
                    text: qsTr("Source code")
                    onClicked: Qt.openUrlExternally(page.repository)
                }
                ActionPill {
                    text: qsTr("Privacy policy")
                    onClicked: Qt.openUrlExternally(page.repository + "/blob/main/PRIVACY.md")
                }
            }

            SectionHeader { text: qsTr("Report a problem") }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryHighlightColor
                text: qsTr("Problems and ideas are collected on GitHub.")
            }

            ActionPill {
                x: Theme.horizontalPageMargin
                text: qsTr("GitHub issue")
                onClicked: Qt.openUrlExternally(page.repository + "/issues")
            }

            SectionHeader { text: qsTr("Thanks") }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryHighlightColor
                linkColor: Theme.highlightColor
                textFormat: Text.StyledText
                text: qsTr("Protocol knowledge from the community projects %1 and %2.")
                      .arg("<a href=\"https://github.com/radiance-project/ear-web\">ear-web</a>")
                      .arg("<a href=\"https://github.com/DaanHessen/earctl\">earctl</a>")
                onLinkActivated: Qt.openUrlExternally(link)
            }

            SectionHeader { text: qsTr("Development") }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryHighlightColor
                text: qsTr("Developed with the assistance of an AI model (Claude by Anthropic) and tested by the developer on a Jolla Phone (2026).")
            }
        }

        VerticalScrollDecorator { }
    }
}
