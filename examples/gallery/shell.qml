// The gallery in Quickshell:  ./run.sh shell
import Quickshell

ShellRoot {
    FloatingWindow {
        implicitWidth: 1040
        implicitHeight: 720
        title: "qmlcn gallery"
        Gallery { anchors.fill: parent }
    }
}
