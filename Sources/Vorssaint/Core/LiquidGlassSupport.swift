// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (C) 2026 Vorssaint

import Foundation

/// Detection and settings gate for Liquid Glass visuals on macOS 26 and later.
enum LiquidGlassSupport {
    static func sanitizedTint(_ value: Double) -> Double {
        guard value.isFinite else { return 0 }
        return min(1, max(0, value))
    }

    /// Keeps custom dark-mode glass tints lighter without changing saved preferences.
    static func effectiveTint(_ value: Double, darkMode: Bool) -> Double {
        sanitizedTint(value) * (darkMode ? 0.75 : 1)
    }

    /// Whether the host operating system supports native Liquid Glass.
    static var isSupported: Bool {
        if #available(macOS 26.0, *) {
            return true
        }
        return false
    }

    /// Select the preference for the surface that owns the mixer.
    static func isEnabled(inNotch: Bool, windows: Bool, island: Bool) -> Bool {
        guard isSupported else { return false }
        return inNotch ? island : windows
    }
}
