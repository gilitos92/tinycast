import CoreGraphics
import Foundation

/// Where Stage Manager's strip sits and how much room it keeps. See window-management.md.
enum StageStripPolicy {
    typealias Edge = WindowPlacementEngine.StageStripEdge

    static let defaultWidth = 190
    static let widthRange = 100...400

    /// The strip takes the side the Dock leaves free, else the reading direction's leading side.
    static func edge(dockOrientation: String?, rightToLeft: Bool) -> Edge {
        switch dockOrientation {
        case "left": .right
        case "right": .left
        default: rightToLeft ? .right : .left
        }
    }

    /// Every display keeps its strip free, shown or not: Stage Manager gives each display one.
    static func reserving(
        width: CGFloat, along edge: Edge, in screens: [WindowPlacementEngine.Screen]
    ) -> [WindowPlacementEngine.Screen] {
        screens.map { $0.reservingStageStrip(width: width, along: edge) }
    }
}
