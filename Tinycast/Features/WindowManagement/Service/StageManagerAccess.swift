import AppKit

/// Stage Manager's live state, read from its own preferences as Rectangle and Loop do.
@MainActor
enum StageManagerAccess {
    /// `screens` with the strip kept free while Stage Manager is on; unchanged when `width` is 0.
    static func reservingStrip(
        width: CGFloat, in screens: [WindowPlacementEngine.Screen]
    ) -> [WindowPlacementEngine.Screen] {
        guard width > 0, isEnabled else { return screens }
        let edge = StageStripPolicy.edge(
            dockOrientation: UserDefaults(suiteName: "com.apple.dock")?.string(forKey: "orientation"),
            rightToLeft: systemReadsRightToLeft)
        return StageStripPolicy.reserving(width: width, along: edge, in: screens)
    }

    /// On, whether or not the strip shows right now or hides until the pointer reaches the edge.
    private static var isEnabled: Bool {
        UserDefaults(suiteName: "com.apple.WindowManager")?.bool(forKey: "GloballyEnabled") ?? false
    }

    /// The system language, not ours: Tinycast's own language setting does not move the strip.
    private static var systemReadsRightToLeft: Bool {
        let global = UserDefaults.standard.persistentDomain(forName: UserDefaults.globalDomain)
        let language = (global?["AppleLanguages"] as? [String])?.first ?? "en"
        return Locale.Language(identifier: language).characterDirection == .rightToLeft
    }
}
