// The gallery as a plain Qt Quick app:  ./run.sh   (or: qml main.qml)
import QtQuick

Window {
    width: 1040
    height: 720
    visible: true
    title: "qmlcn gallery"
    Gallery { anchors.fill: parent }
}
