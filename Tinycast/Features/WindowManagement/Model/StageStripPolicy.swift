import CoreGraphics
import Foundation

/// Where Stage Manager's strip sits and which displays show it. See window-management.md.
enum StageStripPolicy {
    typealias Edge = WindowPlacementEngine.StageStripEdge

    static let defaultWidth = 190
    static let widthRange = 100...400

    /// One app in the strip is a thumbnail plus its icon; a lone window is a drag in flight.
    private static let minimumWindows = 2

    /// The strip takes the side the Dock leaves free, else the reading direction's leading side.
    static func edge(dockOrientation: String?, rightToLeft: Bool) -> Edge {
        switch dockOrientation {
        case "left": .right
        case "right": .left
        default: rightToLeft ? .right : .left
        }
    }

    /// The ids of the displays whose strip is up, from Stage Manager's own window frames.
    static func screensShowingStrip(
        windows: [CGRect], on screens: [WindowPlacementEngine.Screen], edge: Edge
    ) -> Set<Int> {
        var counts: [Int: Int] = [:]
        for window in windows {
            let rows = screens.filter {
                $0.frame.minY <= window.minY && window.maxY <= $0.frame.maxY
            }
            // A strip slid aside for a covering window still sits nearest its own display's edge.
            let host = rows.min { distance(window, $0, edge) < distance(window, $1, edge) }
            if let host { counts[host.id, default: 0] += 1 }
        }
        return Set(counts.filter { $0.value >= minimumWindows }.keys)
    }

    /// `screens` with the strip kept free on each display that shows it.
    static func reserving(
        width: CGFloat, along edge: Edge, on showing: Set<Int>,
        in screens: [WindowPlacementEngine.Screen]
    ) -> [WindowPlacementEngine.Screen] {
        screens.map {
            showing.contains($0.id) ? $0.reservingStageStrip(width: width, along: edge) : $0
        }
    }

    private static func distance(
        _ window: CGRect, _ screen: WindowPlacementEngine.Screen, _ edge: Edge
    ) -> CGFloat {
        switch edge {
        case .left: abs(window.minX - screen.frame.minX)
        case .right: abs(screen.frame.maxX - window.maxX)
        }
    }
}
