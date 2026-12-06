import QtQuick
import QtQuick.Templates as T

// A rule between groups of MenuItems.
T.MenuSeparator {
    implicitWidth: implicitContentWidth + leftPadding + rightPadding
    implicitHeight: implicitContentHeight + topPadding + bottomPadding
    topPadding: 4
    bottomPadding: 4
    leftPadding: -4
    rightPadding: -4

    contentItem: Rectangle {
        implicitHeight: Theme.borderWidth
        color: Theme.border
    }
}
