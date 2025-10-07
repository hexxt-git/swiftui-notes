import SwiftUI
import UIKit

extension Color {
    /// Get hue, saturation, brightness, alpha from a SwiftUI Color
    func toHSB() -> (hue: CGFloat, saturation: CGFloat, brightness: CGFloat, alpha: CGFloat)? {
        let uiColor = UIColor(self)
        var h: CGFloat = 0
        var s: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        if uiColor.getHue(&h, saturation: &s, brightness: &b, alpha: &a) {
            return (h, s, b, a)
        }
        return nil
    }
    
    func coerce() -> Color {
        let hsb = self.toHSB()!
        if hsb.saturation > 0.3 {
            let hue = hsb.hue
            let saturation = max(0.5, hsb.saturation)
            let brightness = max(0.5, hsb.brightness)
            
            return Color(hue: hue, saturation: saturation, brightness: brightness)
        } else {
            let hue = hsb.hue
            let brightness = min(0.5, hsb.brightness)
            let saturation = hsb.saturation > 0.1 ? 0.5 : 0.0
            return Color(hue: hue, saturation: saturation, brightness: brightness)
        }
    }
}
