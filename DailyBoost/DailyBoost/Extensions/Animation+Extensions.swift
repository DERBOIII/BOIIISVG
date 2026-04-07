import SwiftUI

extension Animation {
    static let bouncy = Animation.spring(response: 0.5, dampingFraction: 0.6)
    static let smooth = Animation.spring(response: 0.6, dampingFraction: 0.8)
    static let snappy = Animation.spring(response: 0.35, dampingFraction: 0.7)
    static let gentle = Animation.easeInOut(duration: 0.4)
    static let quick = Animation.easeOut(duration: 0.2)

    static func staggered(index: Int, baseDelay: Double = 0.05) -> Animation {
        Animation.spring(response: 0.5, dampingFraction: 0.7)
            .delay(Double(index) * baseDelay)
    }
}
