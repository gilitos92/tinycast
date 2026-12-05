import AppKit

/// Stage Manager's live state, read from its own preferences and windows as Rectangle and Loop do.
@MainActor
enum StageManagerAccess {
    private static let bundleID = "com.apple.WindowManager"

    /// `screens` with the strip kept free wherever it is up; unchanged when `width` is 0.
    static func reservingStrip(
        width: CGFloat, in screens: [WindowPlacementEngine.Screen]
    ) -> [WindowPlacementEngine.Screen] {
        guard width > 0, showsStrip else { return screens }
        let edge = StageStripPolicy.edge(
            dockOrientation: UserDefaults(suiteName: "com.apple.dock")?.string(forKey: "orientation"),
            rightToLeft: systemReadsRightToLeft)
        let showing = StageStripPolicy.screensShowingStrip(
            windows: stripWindowFrames(), on: screens, edge: edge)
        return StageStripPolicy.reserving(width: width, along: edge, on: showing, in: screens)
    }

    /// On, and not set to hide recent apps until the pointer reaches the edge.
    private static var showsStrip: Bool {
        guard let defaults = UserDefaults(suiteName: bundleID) else { return false }
        return defaults.bool(forKey: "GloballyEnabled") && !defaults.bool(forKey: "AutoHide")
    }

    /// The system language, not ours: Tinycast's own language setting does not move the strip.
    private static var systemReadsRightToLeft: Bool {
        let global = UserDefaults.standard.persistentDomain(forName: UserDefaults.globalDomain)
        let language = (global?["AppleLanguages"] as? [String])?.first ?? "en"
        return Locale.Language(identifier: language).characterDirection == .rightToLeft
    }

    /// Window-server bounds share AX space; titles are never read, so no Screen Recording grant.
    private static func stripWindowFrames() -> [CGRect] {
        let owners = Set(
            NSRunningApplication.runningApplications(withBundleIdentifier: bundleID)
                .map(\.processIdentifier))
        let options: CGWindowListOption = [.optionOnScreenOnly, .excludeDesktopElements]
        guard !owners.isEmpty,
            let listing = CGWindowListCopyWindowInfo(options, kCGNullWindowID) as? [[String: Any]]
        else { return [] }
        return listing.compactMap { window in
            guard let pid = window[kCGWindowOwnerPID as String] as? pid_t, owners.contains(pid),
                let bounds = window[kCGWindowBounds as String] as? NSDictionary
            else { return nil }
            return CGRect(dictionaryRepresentation: bounds as CFDictionary)
        }
    }
}
