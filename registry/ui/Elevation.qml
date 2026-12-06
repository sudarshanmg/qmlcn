import QtQuick
import QtQuick.Effects

// The theme's drop shadow, as a layer effect for floating surfaces:
//   background: Rectangle {
//       layer.enabled: control.shadow && GraphicsInfo.api !== GraphicsInfo.Software
//       layer.effect: Elevation {}
//   }
// GPU only; on the software renderer the surface simply has no shadow.
MultiEffect {
    shadowEnabled: true
    shadowColor: Theme.shadowColor
    shadowBlur: Theme.shadowBlur
    shadowVerticalOffset: Theme.shadowOffsetY
    shadowOpacity: Theme.shadowOpacity
}
