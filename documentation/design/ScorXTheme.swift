//  ScorXTheme.swift
//  Design tokens and core styles from the ScorX design specification v1.0.
//  To change the brand accent, edit the three accent entries in `Palette` only.

import SwiftUI

// MARK: - Colour

enum Palette {
    // (dark, light)
    static let bg            = adaptive(0x0B1220, 0xF7F8FA)
    static let bgSunken      = adaptive(0x070C16, 0xECEFF3)
    static let surface       = adaptive(0x141C2B, 0xFFFFFF)
    static let surfaceRaised = adaptive(0x1A2335, 0xEEF1F5)
    static let border        = adaptive(0x263043, 0xD5DBE4)
    static let divider       = adaptive(0x1E2738, 0xE3E7ED)
    static let textPrimary   = adaptive(0xEEF2F6, 0x0B1220)
    static let textSecondary = adaptive(0x8C97AB, 0x5B6577)
    static let textTertiary  = adaptive(0x5E6A80, 0x9AA3B2)
    static let danger        = adaptive(0xFF5A5F, 0xD92D3A)

    // Brand accent (swap these three for Volt: 0xC6F432 / 0xB0DA22 / onAccent 0x0B1220)
    static let accent        = adaptive(0x2EE6D0, 0x0FA593)
    static let accentPressed = adaptive(0x22C7B4, 0x0B8C7D)
    static let accentText    = adaptive(0x2EE6D0, 0x0B7F72)
    static let onAccent      = adaptive(0x0B1220, 0xFFFFFF)

    private static func adaptive(_ dark: UInt32, _ light: UInt32) -> Color {
        Color(UIColor { $0.userInterfaceStyle == .light ? UIColor(hex: light) : UIColor(hex: dark) })
    }
}

private extension UIColor {
    convenience init(hex: UInt32) {
        self.init(red: CGFloat((hex >> 16) & 0xFF) / 255,
                  green: CGFloat((hex >> 8) & 0xFF) / 255,
                  blue: CGFloat(hex & 0xFF) / 255,
                  alpha: 1)
    }
}

// MARK: - Session types

enum SessionType: String, CaseIterable {
    case game = "Game", training = "Training", workout = "Workout"
}

struct SessionSwatch: View {
    let type: SessionType?
    var size: CGFloat = 36
    var label: String? = nil

    var body: some View {
        RoundedRectangle(cornerRadius: Radius.tile)
            .fill(fill)
            .overlay(
                RoundedRectangle(cornerRadius: Radius.tile)
                    .strokeBorder(type == .training ? Palette.accent : .clear, lineWidth: 1.5)
            )
            .frame(height: size)
            .overlay(Text(label ?? "").font(.ssCaption).foregroundStyle(textColor))
            .accessibilityLabel(type?.rawValue ?? "Nothing logged")
    }

    private var fill: Color {
        switch type {
        case .game: Palette.accent
        case .training: .clear
        case .workout: Palette.textPrimary
        case nil: Palette.surface
        }
    }

    private var textColor: Color {
        switch type {
        case .game: Palette.onAccent
        case .training: Palette.accent
        case .workout: Palette.bg
        case nil: Palette.textTertiary
        }
    }
}

// MARK: - Typography

extension Font {
    static let ssStatXL   = Font.system(size: 34, weight: .bold).monospacedDigit()
    static let ssTitle    = Font.system(.largeTitle, weight: .bold)
    static let ssSection  = Font.system(.title2, weight: .bold)
    static let ssStat     = Font.system(size: 24, weight: .semibold).monospacedDigit()
    static let ssHeadline = Font.system(.headline, weight: .semibold)
    static let ssBody     = Font.system(.body)
    static let ssSubhead  = Font.system(.subheadline)
    static let ssCaption  = Font.system(.footnote)
    static let ssMicro    = Font.system(.caption2, weight: .medium)
}

// MARK: - Spacing and shape

enum Space {
    static let xs: CGFloat = 4, s: CGFloat = 8, m: CGFloat = 12
    static let l: CGFloat = 16, xl: CGFloat = 24, xxl: CGFloat = 32
    static let margin: CGFloat = 16
}

enum Radius {
    static let field: CGFloat = 12
    static let tile: CGFloat = 8
    static let sheet: CGFloat = 20
}

enum Size {
    static let primaryButton: CGFloat = 56
    static let field: CGFloat = 56
    static let chip: CGFloat = 32
    static let minTap: CGFloat = 44
    static let recordButton: CGFloat = 56
}

// MARK: - Buttons

struct ScorXButtonStyle: ButtonStyle {
    enum Kind { case primary, secondary, destructive, compact }
    var kind: Kind = .primary

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(kind == .compact ? .system(.subheadline, weight: .semibold) : .system(.body, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(maxWidth: kind == .compact ? nil : .infinity)
            .frame(height: kind == .compact ? 36 : Size.primaryButton)
            .padding(.horizontal, kind == .compact ? Space.l : 0)
            .background(Capsule().fill(fill(pressed: configuration.isPressed)))
            .overlay(Capsule().strokeBorder(stroke, lineWidth: 1))
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
            .sensoryFeedback(.impact(weight: .light), trigger: configuration.isPressed) { _, new in new }
    }

    private var foreground: Color {
        switch kind {
        case .primary, .compact: Palette.onAccent
        case .secondary: Palette.textPrimary
        case .destructive: Palette.danger
        }
    }

    private func fill(pressed: Bool) -> Color {
        switch kind {
        case .primary, .compact: pressed ? Palette.accentPressed : Palette.accent
        case .secondary, .destructive: .clear
        }
    }

    private var stroke: Color {
        switch kind {
        case .primary, .compact: .clear
        case .secondary: Palette.textPrimary
        case .destructive: Palette.danger
        }
    }
}

/// Tertiary text link, e.g. "View in Measure ›"
struct LinkLabel: View {
    let title: String
    var body: some View {
        HStack(spacing: Space.xs) {
            Text(title)
            Image(systemName: "chevron.right").font(.footnote.weight(.semibold))
        }
        .font(.system(.subheadline, weight: .semibold))
        .foregroundStyle(Palette.accentText)
        .frame(minHeight: Size.minTap)
    }
}

// MARK: - Stat block

struct StatBlock: View {
    let label: String
    let value: String
    var unit: String? = nil
    var highlighted = false

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.ssCaption).foregroundStyle(Palette.textSecondary)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value).font(.ssStat)
                    .foregroundStyle(highlighted ? Palette.accent : Palette.textPrimary)
                if let unit {
                    Text(unit).font(.ssCaption).foregroundStyle(Palette.textSecondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Form field (Strava-style)

struct FieldRow<Trailing: View>: View {
    var icon: String? = nil
    let text: String
    var isPlaceholder = false
    @ViewBuilder var trailing: Trailing

    var body: some View {
        HStack(spacing: Space.m) {
            if let icon {
                Image(systemName: icon).font(.system(size: 20)).foregroundStyle(Palette.textSecondary)
            }
            Text(text).font(.ssBody)
                .foregroundStyle(isPlaceholder ? Palette.textSecondary : Palette.textPrimary)
            Spacer(minLength: Space.s)
            trailing.foregroundStyle(Palette.textPrimary)
        }
        .padding(.horizontal, Space.l)
        .frame(minHeight: Size.field)
        .background(RoundedRectangle(cornerRadius: Radius.field).fill(Palette.surface))
        .overlay(RoundedRectangle(cornerRadius: Radius.field).strokeBorder(Palette.border, lineWidth: 1))
    }
}

// MARK: - Sections and dividers

/// Full-width section with standard padding and a hairline below. No card, no border.
struct ScorXSection<Content: View>: View {
    var title: String? = nil
    var action: (title: String, handler: () -> Void)? = nil
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Space.m) {
            if title != nil || action != nil {
                HStack(alignment: .firstTextBaseline) {
                    if let title { Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary) }
                    Spacer()
                    if let action {
                        Button(action.title, action: action.handler)
                            .font(.ssCaption).foregroundStyle(Palette.accentText)
                    }
                }
            }
            content
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.m)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .bottom) { Rectangle().fill(Palette.divider).frame(height: 0.5) }
    }
}

/// 8pt sunken band between unrelated groups, e.g. between feed items.
struct SectionBand: View {
    var body: some View { Palette.bgSunken.frame(height: 8) }
}

// MARK: - Sheet header (Strava pattern)

struct SheetHeader: View {
    let title: String
    var leadingTitle = "Cancel"
    let onLeading: () -> Void

    var body: some View {
        ZStack {
            Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
            HStack {
                Button(leadingTitle, action: onLeading)
                    .font(.ssBody)
                    .foregroundStyle(Palette.textPrimary)
                    .padding(.horizontal, Space.l)
                    .frame(height: 40)
                    .background(Capsule().fill(Palette.surfaceRaised))
                Spacer()
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.s)
    }
}

// MARK: - App-wide setup

extension View {
    /// Apply once at the root of the app.
    func scorxAppearance() -> some View {
        self
            .tint(Palette.accent)
            .background(Palette.bg.ignoresSafeArea())
            .toolbarBackground(Palette.bg, for: .navigationBar, .tabBar)
            .toolbarBackground(.visible, for: .navigationBar, .tabBar)
    }

    /// Use on any List so it doesn't fall back to grey grouped styling.
    func scorxList() -> some View {
        self
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
            .background(Palette.bg)
    }
}
