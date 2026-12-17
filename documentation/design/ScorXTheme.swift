//  ScorXTheme.swift
//  Design tokens and core styles from the ScorX design specification v1.1 (December 2026).
//  Spec: Documentation/scorx-design-spec.md. Mockups: Design/scorx-train-guided-plan-ds1.html, Design/scorx-program-builder-ds1.html,
//  Design/scorx-home-feed-ds1.html.
//
//  This is the design system for REDESIGNED screens. It sits alongside the legacy design system
//  (Theme.swift: ScorXColors, ScorXTypography, ScorXLayout…; Extensions/ColorExtensions.swift: Color.canvas, .surface, .turq…).
//  Don't mix them in one screen: a screen is either on this theme or on the legacy one.
//  The legacy files stay until every screen has moved over; don't delete them yet.
//  Note: `Palette.surface` (here) and `Color.surface` (legacy token) are different colours.
//
//  To change the brand accent, edit the four accent entries in `Palette` only.
//
//  What's new since v1.0 (see "What changed in 1.1" in the spec):
//  - Darker `bgSunken` / `divider` in dark mode; 2pt section lines and 10pt group bands.
//  - `achieve` / `achieveText` / `onAchieve`: the achievement colour, for PBs, goals hit and streaks only.
//  - Selected chips, segments and days are teal outlines (`ScorXChip`, `ScorXSegmented`, `DayPicker`).
//  - Today in the week calendar gets a teal ring (`WeekDayCell`).
//  - Heavier hero numbers (`HeroNumber`), `statHero` for the PB moment.
//  - New components: `ScorXProgressBar`, `StepBar`, `TrendChart`, `ScorXStepper`, `CompactInputCell`,
//    `AchievementBadge`, `PBMedal`, `WarningRow`, `ActionMenuRows`, mixed-day `SessionSwatch`.
//  - Entrance motion respects Reduce Motion everywhere.
//
//  Revised 12 Dec 2026: workouts are an off-white OUTLINE (was solid); the mixed day is a diagonal line inside
//  the teal outline; `SessionType.recovery` (rest fill + leaf, adds 0 to load); planned sessions are dashed
//  (`isPlanned`: 2.5pt for a game, 1pt otherwise); `TrendChart` shows the real number (no inverted axis).

import SwiftUI
import Charts

// MARK: - Colour

enum Palette {
    // (dark, light)
    static let bg            = adaptive(0x0B1220, 0xF7F8FA)
    static let bgSunken      = adaptive(0x04070D, 0xE6EAF0)   // v1.1: darker; group bands
    static let surface       = adaptive(0x141C2B, 0xFFFFFF)
    static let surfaceRaised = adaptive(0x1A2335, 0xEEF1F5)
    static let border        = adaptive(0x263043, 0xD5DBE4)
    static let divider       = adaptive(0x04070D, 0xE3E7ED)   // v1.1: darker than bg in dark mode
    static let textPrimary   = adaptive(0xEEF2F6, 0x0B1220)
    static let textSecondary = adaptive(0x8C97AB, 0x5B6577)
    static let textTertiary  = adaptive(0x5E6A80, 0x9AA3B2)
    static let danger        = adaptive(0xFF5A5F, 0xD92D3A)

    // Brand accent: taps, your data, your current choice.
    // (Swap for Volt: 0xC6F432 / 0xB0DA22 / text 0xC6F432 dark, 0x5A7300 light / onAccent 0x0B1220)
    static let accent        = adaptive(0x2EE6D0, 0x0FA593)
    static let accentPressed = adaptive(0x22C7B4, 0x0B8C7D)
    static let accentText    = adaptive(0x2EE6D0, 0x0B7F72)
    static let onAccent      = adaptive(0x0B1220, 0x0B1220) // navy on teal in both modes (6.1:1 light, 11.9:1 dark)

    // v1.1 achievement colour: PB badge, PB moment, PB count, goal hit, streaks. Nothing else.
    static let achieve       = adaptive(0xFFB547, 0xF5A524) // fills
    static let achieveText   = adaptive(0xFFB547, 0xA15C00) // text (10.7:1 dark, 5.2:1 on white)
    static let onAchieve     = adaptive(0x0B1220, 0x0B1220) // navy on amber (9.2:1 light)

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

// MARK: - Typography

extension Font {
    static let ssStatHero = Font.system(size: 56, weight: .heavy).monospacedDigit()   // v1.1: PB moment only
    static let ssStatXL   = Font.system(size: 34, weight: .heavy).monospacedDigit()   // v1.1: heavy (was bold)
    static let ssTitle    = Font.system(.largeTitle, weight: .bold)
    static let ssSection  = Font.system(.title2, weight: .bold)
    static let ssStat     = Font.system(size: 24, weight: .semibold).monospacedDigit()
    static let ssHeadline = Font.system(.headline, weight: .semibold)
    static let ssBody     = Font.system(.body)
    static let ssSubhead  = Font.system(.subheadline)
    static let ssCaption  = Font.system(.footnote)
    static let ssMicro    = Font.system(.caption2, weight: .medium)
}

// MARK: - Spacing, size and shape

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
    static let compactField: CGFloat = 44     // v1.1: table cells only
    static let chip: CGFloat = 32
    static let segmentTrack: CGFloat = 44     // v1.1
    static let minTap: CGFloat = 44
    static let recordButton: CGFloat = 56
    static let sectionLine: CGFloat = 2       // v1.1: between sections
    static let rowLine: CGFloat = 0.5         // between rows
    static let band: CGFloat = 10             // v1.1: between groups (was 8)
    static let progressBar: CGFloat = 10      // v1.1
    static let stepBar: CGFloat = 4           // v1.1
    static let iconButton: CGFloat = 44       // 13 Dec: tap target; the visual is 36
    static let iconTileSmall: CGFloat = 28
    static let iconTile: CGFloat = 36
    static let checkbox: CGFloat = 26
    static let tag: CGFloat = 24
    static let bottomBarPadding: CGFloat = 16
    static let readableWidth: CGFloat = 600   // iPad cap for Train screens
}

// MARK: - Motion

enum Motion {
    static let standard = Animation.easeOut(duration: 0.25)
    static let barGrow = Animation.timingCurve(0.2, 0.8, 0.2, 1, duration: 0.8)
    static let lineDraw = Animation.timingCurve(0.3, 0.7, 0.2, 1, duration: 1.1)
    static let heroRise = Animation.timingCurve(0.2, 0.8, 0.2, 1, duration: 0.6)
    static let pop = Animation.spring(response: 0.45, dampingFraction: 0.55)
}

// MARK: - Session types

enum SessionType: String, CaseIterable {
    case game = "Game", training = "Training", workout = "Workout", mixed = "Mixed", recovery = "Recovery"
}

/// Day cell / icon tile styled by session type (spec §2.4, revised 12 Dec 2026).
/// - Game: solid teal. Training: teal outline. Workout: off-white outline. Mixed: teal outline with a diagonal line.
/// - Recovery: the rest fill with a leaf; it adds nothing to load.
/// - `isPlanned`: dashed outline in the type's colour, 2.5pt for a game, 1pt for everything else.
///   A planned day with no type (`type == nil`) is an empty future day: 1.5pt `border` outline.
struct SessionSwatch: View {
    let type: SessionType?
    var size: CGFloat = 36
    var label: String? = nil
    var isPlanned = false
    var icon: String? = nil          // SF Symbol, drawn when there is no label (not for recovery / mixed)

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: Radius.tile).fill(fill)
            if type == .mixed && !isPlanned {
                DiagonalLine().stroke(Palette.textSecondary, lineWidth: 2)
                    .clipShape(RoundedRectangle(cornerRadius: Radius.tile))
            }
            RoundedRectangle(cornerRadius: Radius.tile)
                .strokeBorder(strokeColor, style: strokeStyle)
            if type == .recovery {
                Image(systemName: "leaf").font(.system(size: size * 0.42)).foregroundStyle(textColor)
            } else if let label, type != .mixed {
                Text(label).font(.ssCaption.weight(.semibold)).foregroundStyle(textColor)
            } else if let icon, type != .mixed {
                Image(systemName: icon).font(.system(size: size * 0.42)).foregroundStyle(textColor)
            }
        }
        .frame(height: size)
        .accessibilityElement()
        .accessibilityLabel(accessibilityText)
    }

    private var accessibilityText: String {
        let name = type?.rawValue ?? (isPlanned ? "Nothing planned" : "Nothing logged")
        let base = isPlanned && type != nil ? "Planned \(name.lowercased())" : name
        return label.map { "\(base), \($0)" } ?? base
    }

    private var fill: Color {
        if isPlanned { return .clear }
        switch type {
        case .game: return Palette.accent
        case .training, .workout, .mixed: return .clear
        case .recovery, nil: return Palette.surface
        }
    }

    private var strokeColor: Color {
        switch type {
        case .game, .training, .mixed: return Palette.accent
        case .workout: return Palette.textPrimary
        case .recovery: return isPlanned ? Palette.textPrimary : .clear
        case nil: return isPlanned ? Palette.border : .clear
        }
    }

    private var strokeStyle: StrokeStyle {
        guard isPlanned, type != nil else { return StrokeStyle(lineWidth: type == .game ? 0 : 1.5) }
        let width: CGFloat = type == .game ? 2.5 : 1
        return StrokeStyle(lineWidth: width, dash: [width * 2.5, width * 2])
    }

    private var textColor: Color {
        switch type {
        case .game: return isPlanned ? Palette.accentText : Palette.onAccent
        case .training: return Palette.accentText
        case .workout: return Palette.textPrimary
        case .recovery: return Palette.textSecondary
        case .mixed, nil: return Palette.textTertiary
        }
    }
}

/// Top-right to bottom-left diagonal, for the mixed-day tile.
private struct DiagonalLine: Shape {
    func path(in rect: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: rect.maxX, y: rect.minY))
        p.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        return p
    }
}

/// One column of the week calendar (spec §6.7): weekday letter above the day cell.
/// Today keeps its own fill and gets a 2pt teal ring, offset 3pt, with a teal letter.
struct WeekDayCell: View {
    let weekday: String          // "M", "T", …
    let type: SessionType?
    var label: String? = nil
    var isToday = false
    var isDone = false
    var isPlanned = false

    var body: some View {
        VStack(spacing: 6) {
            Text(weekday)
                .font(isToday ? .ssMicro.weight(.semibold) : .ssMicro)
                .foregroundStyle(isToday ? Palette.accentText : Palette.textSecondary)
            SessionSwatch(type: type, label: isDone ? nil : label, isPlanned: isPlanned)
                .overlay {
                    if isDone && type != .recovery {
                        Image(systemName: "checkmark").font(.system(size: 14, weight: .bold))
                            .foregroundStyle(type == .game ? Palette.onAccent : type == .workout ? Palette.textPrimary : Palette.accentText)
                    }
                }
                .padding(isToday ? 3 : 0)
                .overlay {
                    if isToday {
                        RoundedRectangle(cornerRadius: Radius.tile + 3).strokeBorder(Palette.accent, lineWidth: 2)
                    }
                }
                .padding(isToday ? -3 : 0)
                .frame(maxWidth: 40)
        }
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(isToday ? .isSelected : [])
    }
}

// MARK: - Buttons

struct ScorXButtonStyle: ButtonStyle {
    enum Kind { case primary, secondary, destructive, compact, compactSecondary }
    var kind: Kind = .primary

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(isCompact ? .system(.subheadline, weight: .semibold) : .system(.body, weight: .semibold))
            .foregroundStyle(foreground)
            .frame(maxWidth: isCompact ? nil : .infinity)
            .frame(height: isCompact ? 36 : Size.primaryButton)
            .padding(.horizontal, isCompact ? Space.l : 0)
            .background(Capsule().fill(fill(pressed: configuration.isPressed)))
            .overlay(Capsule().strokeBorder(stroke, lineWidth: 1))
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
            .sensoryFeedback(.impact(weight: .light), trigger: configuration.isPressed) { _, new in new }
    }

    private var isCompact: Bool { kind == .compact || kind == .compactSecondary }

    private var foreground: Color {
        switch kind {
        case .primary, .compact: Palette.onAccent
        case .secondary, .compactSecondary: Palette.textPrimary
        case .destructive: Palette.danger
        }
    }

    private func fill(pressed: Bool) -> Color {
        switch kind {
        case .primary, .compact: pressed ? Palette.accentPressed : Palette.accent
        case .secondary, .compactSecondary, .destructive: .clear
        }
    }

    private var stroke: Color {
        switch kind {
        case .primary, .compact: .clear
        case .secondary, .compactSecondary: Palette.textPrimary
        case .destructive: Palette.danger
        }
    }
}

/// Tertiary text link, e.g. "View calendar ›"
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

// MARK: - Numbers

/// The one hero number on a screen (spec §6.10): statXL heavy, tight tracking, teal, smaller unit.
/// Rises into place on first appearance.
struct HeroNumber: View {
    let value: String
    var unit: String? = nil
    var caption: String? = nil       // e.g. "now · target 3.30 s"
    var style: Font = .ssStatXL
    var color: Color = Palette.accentText

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var shown = false

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: Space.s) {
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value).font(style).tracking(style == .ssStatHero ? -1.6 : -0.7)
                if let unit { Text(unit).font(.system(size: style == .ssStatHero ? 22 : 17, weight: .semibold)) }
            }
            .foregroundStyle(color)
            .offset(y: shown || reduceMotion ? 0 : 8)
            .opacity(shown || reduceMotion ? 1 : 0)
            if let caption {
                Text(caption).font(.ssSubhead).foregroundStyle(Palette.textSecondary)
            }
        }
        .onAppear { if !reduceMotion { withAnimation(Motion.heroRise.delay(0.05)) { shown = true } } }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Stat block

struct StatBlock: View {
    enum Emphasis { case none, accent, achievement }

    let label: String
    let value: String
    var unit: String? = nil
    var emphasis: Emphasis = .none

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(label).font(.ssCaption).foregroundStyle(Palette.textSecondary)
            HStack(alignment: .firstTextBaseline, spacing: 2) {
                Text(value).font(.ssStat).foregroundStyle(valueColor)
                if let unit {
                    Text(unit).font(.ssCaption).foregroundStyle(Palette.textSecondary)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private var valueColor: Color {
        switch emphasis {
        case .none: Palette.textPrimary
        case .accent: Palette.accentText
        case .achievement: Palette.achieveText
        }
    }
}

// MARK: - Form fields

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

/// v1.1: 44pt numeric cell for tables (sets × reps). Single fields stay 56pt.
struct CompactInputCell: View {
    @Binding var text: String
    var placeholder = ""
    var unit: String? = nil
    var accessibilityLabel: String

    @FocusState private var focused: Bool

    var body: some View {
        HStack(spacing: 6) {
            TextField(placeholder, text: $text)
                .keyboardType(.decimalPad)
                .multilineTextAlignment(.center)
                .font(.system(.body, weight: .semibold).monospacedDigit())
                .frame(maxWidth: 64)
                .focused($focused)
                .accessibilityLabel(accessibilityLabel)
            if let unit { Text(unit).font(.ssCaption).foregroundStyle(Palette.textSecondary) }
        }
        .frame(maxWidth: .infinity)
        .frame(height: Size.compactField)
        .background(RoundedRectangle(cornerRadius: Radius.field).fill(Palette.surface))
        .overlay(RoundedRectangle(cornerRadius: Radius.field)
            .strokeBorder(focused ? Palette.accent : Palette.border, lineWidth: focused ? 1.5 : 1))
        .contentShape(Rectangle())
        .onTapGesture { focused = true }
    }
}

/// v1.1 stepper (spec §6.13): − value + in a 56pt field row.
struct ScorXStepper: View {
    @Binding var value: Int
    var range: ClosedRange<Int>
    var unit: String
    var accessibilityLabel: String
    /// 13 Dec: how much one tap changes the value (Ramp seconds step by 5).
    var step: Int = 1
    /// 13 Dec: show "+2" for positive values (Ramp changes).
    var showsSign = false

    var body: some View {
        HStack {
            stepButton("minus", enabled: value - step >= range.lowerBound) { value -= step }
            Spacer()
            HStack(alignment: .firstTextBaseline, spacing: 4) {
                Text(showsSign && value > 0 ? "+\(value)" : "\(value)").font(.ssStat)
                Text(unit).font(.ssCaption).foregroundStyle(Palette.textSecondary)
            }
            Spacer()
            stepButton("plus", enabled: value + step <= range.upperBound) { value += step }
        }
        .padding(.horizontal, Space.s)
        .frame(height: Size.field)
        .background(RoundedRectangle(cornerRadius: Radius.field).fill(Palette.surface))
        .overlay(RoundedRectangle(cornerRadius: Radius.field).strokeBorder(Palette.border, lineWidth: 1))
        .sensoryFeedback(.selection, trigger: value)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(accessibilityLabel)
        .accessibilityValue("\(value) \(unit)")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: if value + step <= range.upperBound { value += step }
            case .decrement: if value - step >= range.lowerBound { value -= step }
            @unknown default: break
            }
        }
    }

    private func stepButton(_ icon: String, enabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: icon).font(.system(size: 17, weight: .semibold))
                .frame(width: 40, height: 40)
                .background(Circle().fill(Palette.surfaceRaised))
                .frame(width: Size.minTap, height: Size.minTap)
        }
        .foregroundStyle(enabled ? Palette.textPrimary : Palette.textTertiary)
        .disabled(!enabled)
    }
}

// MARK: - Chips, segments, day picker (spec §6.4)

/// Filter / choice chip. Selected = 1.5pt teal outline + teal text (v1.1).
struct ScorXChip: View {
    enum ChipState { case off, on, secondary, disabled, action }   // secondary = dashed teal (e.g. "Work on"); action = "+ Change"

    let title: String
    var detail: String? = nil       // small trailing label, e.g. "Strength"
    var state: ChipState = .off
    var showsCheck = false          // multi-select: leading checkmark when on
    var symbol: String? = nil       // optional leading SF Symbol (decorative)
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                if state == .action {
                    Image(systemName: "plus").font(.system(size: 13, weight: .bold))
                }
                if showsCheck && state == .on {
                    Image(systemName: "checkmark").font(.system(size: 13, weight: .bold))
                }
                if let symbol {
                    Image(systemName: symbol).font(.ssSubhead).accessibilityHidden(true)
                }
                Text(title).font(.ssSubhead)
                if let detail { Text(detail).font(.ssMicro).opacity(0.8) }
            }
            .padding(.horizontal, 14)
            .frame(height: Size.chip)
            .foregroundStyle(foreground)
            .overlay(outline)
            .contentShape(Capsule())
            .frame(minHeight: Size.minTap)
        }
        .buttonStyle(.plain)
        .disabled(state == .disabled)
        .sensoryFeedback(.selection, trigger: state)
        .accessibilityAddTraits(state == .on ? .isSelected : [])
    }

    private var foreground: Color {
        switch state {
        case .off: Palette.textSecondary
        case .on, .secondary, .action: Palette.accentText
        case .disabled: Palette.textTertiary
        }
    }

    @ViewBuilder private var outline: some View {
        switch state {
        case .on: Capsule().strokeBorder(Palette.accent, lineWidth: 1.5)
        case .secondary: Capsule().strokeBorder(Palette.accent, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
        case .off, .disabled, .action: Capsule().strokeBorder(Palette.border, lineWidth: 1)
        }
    }
}

/// v1.1 segmented control: capsule track, selected segment is a teal outline. Two or three options only.
struct ScorXSegmented<Value: Hashable>: View {
    let options: [(value: Value, title: String)]
    @Binding var selection: Value

    var body: some View {
        HStack(spacing: 4) {
            ForEach(options, id: \.value) { option in
                let on = option.value == selection
                Button { withAnimation(Motion.standard) { selection = option.value } } label: {
                    Text(option.title)
                        .font(on ? .ssSubhead.weight(.semibold) : .ssSubhead)
                        .foregroundStyle(on ? Palette.accentText : Palette.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: 36)
                        .overlay { if on { Capsule().strokeBorder(Palette.accent, lineWidth: 1.5) } }
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .padding(4)
        .frame(height: Size.segmentTrack)
        .background(Capsule().fill(Palette.surface))
        .overlay(Capsule().strokeBorder(Palette.border, lineWidth: 1))
        .sensoryFeedback(.selection, trigger: selection)
    }
}

/// Seven 44pt day capsules; selected days use the chip selected style.
struct DayPicker: View {
    @Binding var selected: Set<Int>          // 0 = Monday
    var letters = ["M", "Tu", "W", "Th", "F", "Sa", "Su"]
    var names = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"]

    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<7, id: \.self) { i in
                let on = selected.contains(i)
                Button {
                    if on { selected.remove(i) } else { selected.insert(i) }
                } label: {
                    Text(letters[i])
                        .font(on ? .ssSubhead.weight(.semibold) : .ssSubhead)
                        .foregroundStyle(on ? Palette.accentText : Palette.textSecondary)
                        .frame(maxWidth: .infinity)
                        .frame(height: Size.minTap)
                        .overlay(Capsule().strokeBorder(on ? Palette.accent : Palette.border, lineWidth: on ? 1.5 : 1))
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(names[i])
                .accessibilityAddTraits(on ? .isSelected : [])
            }
        }
        .sensoryFeedback(.selection, trigger: selected)
    }
}

// MARK: - Progress (spec §6.11)

/// 10pt teal progress bar that grows in once.
struct ScorXProgressBar: View {
    let fraction: Double                 // 0…1
    var height: CGFloat = Size.progressBar
    var delay: Double = 0.1

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var shown = false

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Capsule().fill(Palette.surfaceRaised)
                Capsule().fill(Palette.accent)
                    .frame(width: geo.size.width * min(max(fraction, 0), 1) * (shown || reduceMotion ? 1 : 0))
            }
        }
        .frame(height: height)
        .onAppear { if !reduceMotion { withAnimation(Motion.barGrow.delay(delay)) { shown = true } } }
        .accessibilityElement()
        .accessibilityValue(Text(fraction, format: .percent.precision(.fractionLength(0))))
    }
}

/// Step bar for multi-step flows: one 4pt segment per step, done and current in teal.
struct StepBar: View {
    let step: Int        // 1-based
    let of: Int

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...max(of, 1), id: \.self) { i in
                Capsule().fill(i <= step ? Palette.accent : Palette.surfaceRaised).frame(height: Size.stepBar)
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.bottom, Space.m)
        .accessibilityElement()
        .accessibilityLabel("Step \(step) of \(of)")
    }
}

// MARK: - Trend chart (spec §6.12)

struct TrendPoint: Identifiable {
    let id = UUID()
    let date: Date
    let value: Double
}

/// Teal line with a faint fill, latest-value dot, dashed target and a dotted projection to the target date.
/// The chart shows the real number: a falling sprint time draws a falling line (spec §6.12).
struct TrendChart: View {
    let points: [TrendPoint]
    let target: Double?
    var targetDate: Date? = nil
    var targetLabel: String? = nil         // e.g. "3.30 s"
    let summary: String                    // VoiceOver sentence

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var reveal: CGFloat = 0

    private func y(_ v: Double) -> Double { v }

    private var baseline: Double {
        let all = points.map { y($0.value) } + (target.map { [y($0)] } ?? [])
        let lo = all.min() ?? 0, hi = all.max() ?? 1
        return lo - (hi - lo) * 0.15
    }

    var body: some View {
        Chart {
            ForEach(points) { p in
                AreaMark(x: .value("Date", p.date), yStart: .value("Base", baseline), yEnd: .value("Value", y(p.value)))
                    .foregroundStyle(LinearGradient(colors: [Palette.accent.opacity(0.28), Palette.accent.opacity(0)],
                                                    startPoint: .top, endPoint: .bottom))
                    .interpolationMethod(.monotone)
                LineMark(x: .value("Date", p.date), y: .value("Value", y(p.value)), series: .value("Series", "actual"))
                    .foregroundStyle(Palette.accent)
                    .lineStyle(StrokeStyle(lineWidth: 2.5, lineCap: .round, lineJoin: .round))
                    .interpolationMethod(.monotone)
            }
            if let last = points.last, let target, let targetDate {
                LineMark(x: .value("Date", last.date), y: .value("Value", y(last.value)), series: .value("Series", "projection"))
                    .foregroundStyle(Palette.accent.opacity(0.7))
                    .lineStyle(StrokeStyle(lineWidth: 2, lineCap: .round, dash: [2, 5]))
                LineMark(x: .value("Date", targetDate), y: .value("Value", y(target)), series: .value("Series", "projection"))
                    .foregroundStyle(Palette.accent.opacity(0.7))
                    .lineStyle(StrokeStyle(lineWidth: 2, lineCap: .round, dash: [2, 5]))
            }
            if let target {
                RuleMark(y: .value("Target", y(target)))
                    .foregroundStyle(Palette.textTertiary)
                    .lineStyle(StrokeStyle(lineWidth: 1, dash: [4, 4]))
                    .annotation(position: .top, alignment: .trailing) {
                        if let targetLabel { Text(targetLabel).font(.ssMicro).foregroundStyle(Palette.textSecondary) }
                    }
            }
            if let last = points.last {
                PointMark(x: .value("Date", last.date), y: .value("Value", y(last.value)))
                    .symbolSize(250).foregroundStyle(Palette.accent.opacity(0.25))
                PointMark(x: .value("Date", last.date), y: .value("Value", y(last.value)))
                    .symbolSize(64).foregroundStyle(Palette.accent)
            }
        }
        .chartYAxis(.hidden)
        .chartYScale(domain: .automatic(includesZero: false))
        .chartXAxis {
            AxisMarks(values: .automatic(desiredCount: 3)) { _ in
                AxisValueLabel(format: .dateTime.day().month(.abbreviated)).font(.ssMicro).foregroundStyle(Palette.textSecondary)
            }
        }
        .frame(height: 96)
        .mask(alignment: .leading) {
            GeometryReader { geo in Rectangle().frame(width: geo.size.width * (reduceMotion ? 1 : reveal)) }
        }
        .onAppear { if !reduceMotion { withAnimation(Motion.lineDraw.delay(0.1)) { reveal = 1 } } }
        .accessibilityElement()
        .accessibilityLabel(summary)
    }
}

// MARK: - Achievement (spec §2.5, §6.14, §6.16)

/// "New PB" capsule. Amber only for achievements.
struct AchievementBadge: View {
    var title = "New PB"

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var shown = false

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "trophy").font(.system(size: 12, weight: .semibold))
            Text(title).font(.system(.footnote, weight: .semibold))
        }
        .padding(.leading, 8).padding(.trailing, 10)
        .frame(height: 24)
        .foregroundStyle(Palette.onAchieve)
        .background(Capsule().fill(Palette.achieve))
        .scaleEffect(shown || reduceMotion ? 1 : 0.6)
        .opacity(shown || reduceMotion ? 1 : 0)
        .onAppear { if !reduceMotion { withAnimation(Motion.pop.delay(0.15)) { shown = true } } }
        .accessibilityElement(children: .combine)
    }
}

/// The PB moment medal: amber disc with a trophy and 11 rays, bottom open.
struct PBMedal: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var shown = false
    private let angles: [Double] = [-120, -96, -72, -48, -24, 0, 24, 48, 72, 96, 120]

    var body: some View {
        ZStack {
            Group {
                ForEach(Array(angles.enumerated()), id: \.offset) { i, angle in
                    Capsule().fill(Palette.achieve)
                        .frame(width: 3, height: 18)
                        .offset(y: shown || reduceMotion ? -60 : -40)
                        .opacity(shown || reduceMotion ? 1 : 0)
                        .rotationEffect(.degrees(angle))
                        .animation(reduceMotion ? nil : .easeOut(duration: 0.5).delay(0.35 + Double(i) * 0.03), value: shown)
                }
            }
            Circle().fill(Palette.achieve)
                .frame(width: 76, height: 76)
                .overlay(Image(systemName: "trophy").font(.system(size: 34, weight: .semibold)).foregroundStyle(Palette.onAchieve))
                .background(Circle().fill(Palette.achieve.opacity(0.25)).frame(width: 88, height: 88))
                .scaleEffect(shown || reduceMotion ? 1 : 0.6)
                .animation(reduceMotion ? nil : Motion.pop.delay(0.1), value: shown)
        }
        .frame(width: 150, height: 150)
        .onAppear { shown = true }
        .sensoryFeedback(.success, trigger: shown)
        .accessibilityHidden(true)
    }
}

// MARK: - Warnings (spec §6.17)

/// Neutral warning: icon, one line, one-tap fix. No colour.
/// `.note` is the quiet variant (leaf, secondary text) for things like "Make Sun recovery".
struct WarningRow: View {
    enum Style { case warning, note }

    let message: String
    var fixTitle: String? = nil
    var fix: (() -> Void)? = nil
    var style: Style = .warning
    var icon: String? = nil

    var body: some View {
        HStack(spacing: Space.m) {
            Image(systemName: icon ?? (style == .note ? "leaf" : "exclamationmark.triangle"))
                .font(.system(size: 20)).foregroundStyle(style == .note ? Palette.textSecondary : Palette.textPrimary)
            Text(message).font(.ssSubhead).foregroundStyle(style == .note ? Palette.textSecondary : Palette.textPrimary)
            Spacer(minLength: Space.s)
            if let fixTitle, let fix {
                Button(fixTitle, action: fix).font(.system(.subheadline, weight: .semibold)).foregroundStyle(Palette.accentText)
                    .frame(minHeight: Size.minTap)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Action menu (spec §6.15)

struct ActionMenuItem: Identifiable {
    let id = UUID()
    let icon: String
    let title: String
    var detail: String? = nil
    let action: () -> Void
}

/// Content of the ⋯ sheet: option rows, then the destructive button at the bottom.
/// Present in a `.medium` sheet below a `SheetHeader`.
struct ActionMenuRows: View {
    let items: [ActionMenuItem]
    var destructiveTitle: String? = nil
    var onDestructive: (() -> Void)? = nil

    var body: some View {
        VStack(spacing: 0) {
            ForEach(Array(items.enumerated()), id: \.element.id) { index, item in
                Button(action: item.action) {
                    HStack(spacing: Space.m) {
                        Image(systemName: item.icon).font(.system(size: 18))
                            .frame(width: 36, height: 36)
                            .background(RoundedRectangle(cornerRadius: Radius.tile).fill(Palette.surface))
                            .foregroundStyle(Palette.textSecondary)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.title).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
                            if let detail = item.detail { Text(detail).font(.ssSubhead).foregroundStyle(Palette.textSecondary) }
                        }
                        Spacer()
                    }
                    .padding(.horizontal, Space.margin)
                    .frame(minHeight: 64)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .overlay(alignment: .top) {
                    if index > 0 { Rectangle().fill(Palette.border).frame(height: Size.rowLine).padding(.leading, Space.margin) }
                }
            }
            if let destructiveTitle, let onDestructive {
                Button(destructiveTitle, action: onDestructive)
                    .buttonStyle(ScorXButtonStyle(kind: .destructive))
                    .padding(.horizontal, Space.margin)
                    .padding(.top, Space.l)
            }
        }
    }
}

// MARK: - Sections and separation (spec §5.1)

/// Full-width section on `bg` with standard padding.
/// `separator: .line` ends it on the 2pt dark line; use `.none` when a `SectionBand` or nothing follows.
struct ScorXSection<Content: View>: View {
    enum Separator { case line, none }

    var title: String? = nil
    var action: (title: String, handler: () -> Void)? = nil
    var separator: Separator = .line
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: Space.m) {
            if title != nil || action != nil {
                HStack(alignment: .firstTextBaseline) {
                    if let title { Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary) }
                    Spacer()
                    if let action {
                        Button(action: action.handler) { LinkLabel(title: action.title) }
                    }
                }
            }
            content
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.l)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .bottom) {
            if separator == .line { Rectangle().fill(Palette.divider).frame(height: Size.sectionLine) }
        }
    }
}

/// 10pt darker band between unrelated groups of sections. Never directly after a section line.
struct SectionBand: View {
    var body: some View { Palette.bgSunken.frame(height: Size.band) }
}

/// 0.5pt row separator, inset 16pt.
struct RowDivider: View {
    var inset: CGFloat = Space.margin
    var body: some View { Rectangle().fill(Palette.divider).frame(height: Size.rowLine).padding(.leading, inset) }
}

// MARK: - Sheet header (Strava pattern)

struct SheetHeader: View {
    let title: String
    var leadingTitle = "Cancel"
    var subtitle: String? = nil          // micro line under the title ("Rd 8 · Tigers v Wests")
    let onLeading: () -> Void

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
                if let subtitle { Text(subtitle).font(.ssMicro).foregroundStyle(Palette.textSecondary).lineLimit(1) }
            }
            .padding(.horizontal, 96)
            HStack {
                Button(leadingTitle, action: onLeading)
                    .font(.ssBody)
                    .foregroundStyle(Palette.textPrimary)
                    .padding(.horizontal, Space.l)
                    .frame(height: 40)
                    .background(Capsule().fill(Palette.surface))   // v1.1: surface, so it shows on the surfaceRaised sheet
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

    /// Background for a `.medium` / `.large` sheet.
    func scorxSheet() -> some View {
        self
            .presentationBackground(Palette.surfaceRaised)
            .presentationCornerRadius(Radius.sheet)
    }
}

// MARK: - Train and builder components (13 Dec 2026, spec §6.19)
//
// Added for the Train redesign (Documentation/train-redesign-plan-0-foundations.md). Pure views: values and
// closures only, no environment objects. Mockups: Design/scorx-train-guided-plan-ds1.html,
// Design/scorx-program-builder-ds1.html.

// MARK: Headers, bottom bar, width

extension View {
    /// Caps content at 600pt and centres it (iPad). Lines and bands stop at that width too.
    func scorxReadableWidth(_ max: CGFloat = Size.readableWidth) -> some View {
        self.frame(maxWidth: max).frame(maxWidth: .infinity, alignment: .center)
    }

    /// For a screen that draws its own `ScorXNavHeader`: hides the system bar. Swipe-back keeps working
    /// (see the `UINavigationController` extension below).
    func scorxPushedScreen() -> some View {
        self
            .navigationBarBackButtonHidden(true)
            .toolbar(.hidden, for: .navigationBar)
            .background(Palette.bg.ignoresSafeArea())
    }
}

#if canImport(UIKit)
/// Hiding the system navigation bar disables the edge swipe-back. Re-enabling the recogniser's delegate
/// restores it; it only begins when there is something to pop to.
extension UINavigationController: @retroactive UIGestureRecognizerDelegate {
    override open func viewDidLoad() {
        super.viewDidLoad()
        interactivePopGestureRecognizer?.delegate = self
    }

    public func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        viewControllers.count > 1
    }
}
#endif

/// Tab screen header: avatar, name, sports line, settings icon.
struct ScorXTabHeader: View {
    let name: String
    var subtitle: String? = nil
    var avatar: Image? = nil
    var initials: String = ""
    var onSettings: (() -> Void)? = nil

    var body: some View {
        HStack(spacing: Space.m) {
            ZStack {
                Circle().fill(Palette.surfaceRaised)
                if let avatar {
                    avatar.resizable().scaledToFill().clipShape(Circle())
                } else {
                    Text(initials).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
                }
            }
            .frame(width: 44, height: 44)
            .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 2) {
                Text(name).font(.ssHeadline).foregroundStyle(Palette.textPrimary).lineLimit(1)
                if let subtitle { Text(subtitle).font(.ssCaption).foregroundStyle(Palette.textSecondary).lineLimit(1) }
            }
            Spacer(minLength: Space.s)
            if let onSettings {
                ScorXIconButton(symbol: "gearshape", label: "Settings", action: onSettings)
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.s)
        .frame(maxWidth: .infinity)
        .accessibilityElement(children: .contain)
    }
}

/// Pushed-screen header: back chevron, centred title with optional subtitle ("Step 2 of 3"), one trailing action.
struct ScorXNavHeader: View {
    let title: String
    var subtitle: String? = nil
    var trailing: (title: String, enabled: Bool, action: () -> Void)? = nil
    let onBack: () -> Void

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary).lineLimit(1)
                if let subtitle { Text(subtitle).font(.ssMicro).foregroundStyle(Palette.textSecondary) }
            }
            .padding(.horizontal, 88)
            HStack {
                Button(action: onBack) {
                    Image(systemName: "chevron.left").font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(Palette.textPrimary)
                        .frame(width: Size.minTap, height: Size.minTap)
                        .contentShape(Rectangle())
                }
                .accessibilityLabel("Back")
                Spacer()
                if let trailing {
                    Button(trailing.title, action: trailing.action)
                        .font(.system(.body, weight: .semibold))
                        .foregroundStyle(trailing.enabled ? Palette.accentText : Palette.textTertiary)
                        .frame(minWidth: Size.minTap, minHeight: Size.minTap)
                        .disabled(!trailing.enabled)
                }
            }
        }
        .padding(.horizontal, Space.s)
        .frame(minHeight: 52)
        .background(Palette.bg)
    }
}

/// Sticky bottom action bar: primary button, optional secondary above it. Use as `.safeAreaInset(edge: .bottom)` content.
struct ScorXBottomBar<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        VStack(spacing: Space.s) { content }
            .padding(Size.bottomBarPadding)
            .frame(maxWidth: .infinity)
            .background(Palette.bg)
            .overlay(alignment: .top) { Rectangle().fill(Palette.divider).frame(height: Size.sectionLine) }
    }
}

// MARK: Switcher header (spec §6.1, §6.20)

/// 44pt circle: photo, or initials.
struct ScorXAvatar: View {
    var image: Image? = nil
    var initials: String = ""

    var body: some View {
        ZStack {
            Circle().fill(Palette.surfaceRaised)
            if let image {
                image.resizable().scaledToFill()
            } else {
                Text(initials).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
            }
        }
        .frame(width: 44, height: 44)
        .clipShape(Circle())
        .accessibilityHidden(true)
    }
}

/// Tab header whose lead, name and second line open a dropdown. The trailing button sits outside the
/// menu, so it stays tappable (which `ScorXTabHeader` wrapped in a `Menu` would not allow).
struct ScorXSwitcherHeader<Lead: View, MenuItems: View>: View {
    let name: String
    var subtitle: String? = nil
    var showsMenu = true
    var menuHint = "Switch player"
    var trailing: (symbol: String, label: String, action: () -> Void)? = nil
    @ViewBuilder var lead: Lead
    @ViewBuilder var menuItems: MenuItems

    var body: some View {
        HStack(spacing: Space.m) {
            if showsMenu {
                Menu { menuItems } label: { identity }
                    .buttonStyle(.plain)
                    .accessibilityHint(menuHint)
            } else {
                identity.accessibilityElement(children: .combine)
            }
            Spacer(minLength: Space.s)
            if let trailing {
                ScorXIconButton(symbol: trailing.symbol, label: trailing.label, action: trailing.action)
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.s)
        .frame(maxWidth: .infinity)
    }

    private var identity: some View {
        HStack(spacing: Space.m) {
            lead
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: Space.xs) {
                    Text(name).font(.ssHeadline).foregroundStyle(Palette.textPrimary).lineLimit(1)
                    if showsMenu {
                        Image(systemName: "chevron.down").font(.system(size: 12, weight: .semibold))
                            .foregroundStyle(Palette.textSecondary)
                            .accessibilityHidden(true)
                    }
                }
                if let subtitle { Text(subtitle).font(.ssCaption).foregroundStyle(Palette.textSecondary).lineLimit(2) }
            }
        }
        .contentShape(Rectangle())
    }
}

// MARK: List section (spec §5.1)

/// Section whose rows run edge to edge: a title with an optional trailing action, then rows.
struct ScorXListSection<Accessory: View, Content: View>: View {
    var title: String? = nil
    var separator = true
    @ViewBuilder var accessory: Accessory
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let title {
                HStack(alignment: .center) {
                    Text(title).font(.ssHeadline).foregroundStyle(Palette.textPrimary)
                        .accessibilityAddTraits(.isHeader)
                    Spacer()
                    accessory
                }
                .frame(minHeight: Size.minTap)
                .padding(.horizontal, Space.margin)
            }
            content
        }
        .padding(.top, Space.s)
        .padding(.bottom, Space.xs)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .bottom) {
            if separator { Rectangle().fill(Palette.divider).frame(height: Size.sectionLine) }
        }
    }
}

extension ScorXListSection where Accessory == EmptyView {
    init(title: String? = nil, separator: Bool = true, @ViewBuilder content: () -> Content) {
        self.init(title: title, separator: separator, accessory: { EmptyView() }, content: content)
    }
}

// MARK: Tiles, buttons, rows

/// Rounded tile with an SF Symbol or short text, optionally styled as a session type.
struct ScorXIconTile: View {
    enum TileSize { case small, regular }

    var symbol: String? = nil
    var text: String? = nil
    var size: TileSize = .regular
    var session: SessionType? = nil
    var isPlanned = false

    private var side: CGFloat { size == .small ? Size.iconTileSmall : Size.iconTile }

    var body: some View {
        Group {
            if let session {
                SessionSwatch(type: session, size: side, label: text, isPlanned: isPlanned, icon: symbol)
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: Radius.tile).fill(Palette.surface)
                    if let symbol {
                        Image(systemName: symbol).font(.system(size: side * 0.5)).foregroundStyle(Palette.textSecondary)
                    } else if let text {
                        Text(text).font(.ssSubhead.weight(.semibold)).foregroundStyle(Palette.textPrimary)
                    }
                }
                .frame(height: side)
            }
        }
        .frame(width: side)
    }
}

/// 36pt circle with a 44pt tap target.
struct ScorXIconButton: View {
    let symbol: String
    let label: String          // VoiceOver
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: symbol).font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Palette.textPrimary)
                .frame(width: Size.iconTile, height: Size.iconTile)
                .background(Circle().fill(Palette.surfaceRaised))
                .frame(width: Size.iconButton, height: Size.iconButton)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(label)
    }
}

/// List row: lead tile, title, subtitle, trailing view, chevron. The caller puts `RowDivider` between rows.
struct ScorXListRow<Lead: View, Trailing: View>: View {
    let title: String
    var subtitle: String? = nil
    var showsChevron = false
    var isOff = false
    var dense = false
    var action: (() -> Void)? = nil
    let lead: Lead
    let trailing: Trailing

    init(title: String, subtitle: String? = nil, showsChevron: Bool = false, isOff: Bool = false, dense: Bool = false,
         action: (() -> Void)? = nil, @ViewBuilder lead: () -> Lead, @ViewBuilder trailing: () -> Trailing) {
        self.title = title; self.subtitle = subtitle; self.showsChevron = showsChevron; self.isOff = isOff
        self.dense = dense; self.action = action; self.lead = lead(); self.trailing = trailing()
    }

    private var row: some View {
        HStack(spacing: Space.m) {
            lead
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(dense ? .ssBody : .ssHeadline)
                    .foregroundStyle(isOff ? Palette.textSecondary : Palette.textPrimary)
                if let subtitle { Text(subtitle).font(.ssSubhead).foregroundStyle(Palette.textSecondary) }
            }
            Spacer(minLength: Space.s)
            trailing
            if showsChevron {
                Image(systemName: "chevron.right").font(.footnote.weight(.semibold)).foregroundStyle(Palette.textTertiary)
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, Space.s)
        .frame(minHeight: dense ? 48 : 64)
        .contentShape(Rectangle())
    }

    var body: some View {
        if let action {
            Button(action: action) { row }.buttonStyle(.plain)
        } else {
            row.accessibilityElement(children: .combine)
        }
    }
}

extension ScorXListRow where Lead == EmptyView {
    init(title: String, subtitle: String? = nil, showsChevron: Bool = false, isOff: Bool = false, dense: Bool = false,
         action: (() -> Void)? = nil, @ViewBuilder trailing: () -> Trailing) {
        self.init(title: title, subtitle: subtitle, showsChevron: showsChevron, isOff: isOff, dense: dense,
                  action: action, lead: { EmptyView() }, trailing: trailing)
    }
}

extension ScorXListRow where Trailing == EmptyView {
    init(title: String, subtitle: String? = nil, showsChevron: Bool = false, isOff: Bool = false, dense: Bool = false,
         action: (() -> Void)? = nil, @ViewBuilder lead: () -> Lead) {
        self.init(title: title, subtitle: subtitle, showsChevron: showsChevron, isOff: isOff, dense: dense,
                  action: action, lead: lead, trailing: { EmptyView() })
    }
}

extension ScorXListRow where Lead == EmptyView, Trailing == EmptyView {
    init(title: String, subtitle: String? = nil, showsChevron: Bool = false, isOff: Bool = false, dense: Bool = false,
         action: (() -> Void)? = nil) {
        self.init(title: title, subtitle: subtitle, showsChevron: showsChevron, isOff: isOff, dense: dense,
                  action: action, lead: { EmptyView() }, trailing: { EmptyView() })
    }
}

/// 26pt checkbox: tick, or the pick-order number. A display only: the row around it is the button.
struct ScorXCheckbox: View {
    let isOn: Bool
    var number: Int? = nil

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6).fill(isOn ? Palette.accent : .clear)
            RoundedRectangle(cornerRadius: 6).strokeBorder(isOn ? Palette.accent : Palette.textPrimary, lineWidth: 1.5)
            if isOn {
                if let number {
                    Text("\(number)").font(.system(size: 14, weight: .bold)).foregroundStyle(Palette.onAccent)
                } else {
                    Image(systemName: "checkmark").font(.system(size: 13, weight: .bold)).foregroundStyle(Palette.onAccent)
                }
            }
        }
        .frame(width: Size.checkbox, height: Size.checkbox)
        .sensoryFeedback(.selection, trigger: isOn)
        .accessibilityElement()
        .accessibilityValue(isOn ? "Selected" : "Not selected")
        .accessibilityAddTraits(isOn ? .isSelected : [])
    }
}

/// Small capsule: "Me", "Coach".
struct ScorXTag: View {
    enum Style { case neutral, accent }
    let title: String
    var style: Style = .neutral

    var body: some View {
        Text(title).font(.ssMicro)
            .foregroundStyle(style == .accent ? Palette.accentText : Palette.textSecondary)
            .padding(.horizontal, Space.s)
            .frame(height: Size.tag)
            .overlay(Capsule().strokeBorder(style == .accent ? Palette.accent : Palette.border, lineWidth: 1))
    }
}

// MARK: Inputs

/// 56pt text field: focus ring, optional leading icon, trailing unit, error line.
struct ScorXTextField: View {
    let placeholder: String
    @Binding var text: String
    var icon: String? = nil
    var unit: String? = nil
    var error: String? = nil
    var keyboard: UIKeyboardType = .default
    var accessibilityLabel: String? = nil

    @FocusState private var focused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: Space.m) {
                if let icon { Image(systemName: icon).font(.system(size: 20)).foregroundStyle(Palette.textSecondary) }
                TextField(placeholder, text: $text)
                    .font(.ssBody).foregroundStyle(Palette.textPrimary)
                    .keyboardType(keyboard)
                    .focused($focused)
                    .accessibilityLabel(accessibilityLabel ?? placeholder)
                if let unit { Text(unit).font(.ssSubhead).foregroundStyle(Palette.textSecondary) }
            }
            .padding(.horizontal, Space.l)
            .frame(minHeight: Size.field)
            .background(RoundedRectangle(cornerRadius: Radius.field).fill(Palette.surface))
            .overlay(RoundedRectangle(cornerRadius: Radius.field)
                .strokeBorder(error != nil ? Palette.danger : (focused ? Palette.accent : Palette.border),
                              lineWidth: focused || error != nil ? 1.5 : 1))
            .contentShape(Rectangle())
            .onTapGesture { focused = true }
            if let error { Text(error).font(.ssCaption).foregroundStyle(Palette.danger) }
        }
    }
}

/// Multi-line field, 120pt minimum, with a lock icon when private.
struct ScorXTextArea: View {
    @Binding var text: String
    var placeholder = ""
    var isPrivate = false
    var accessibilityLabel: String

    @FocusState private var focused: Bool

    var body: some View {
        ZStack(alignment: .topLeading) {
            TextEditor(text: $text)
                .scrollContentBackground(.hidden)
                .font(.ssBody).foregroundStyle(Palette.textPrimary)
                .focused($focused)
                .padding(.horizontal, Space.m - 5).padding(.vertical, Space.s - 1)
                .accessibilityLabel(accessibilityLabel)
            if text.isEmpty {
                Text(placeholder).font(.ssBody).foregroundStyle(Palette.textSecondary)
                    .padding(.horizontal, Space.m).padding(.vertical, Space.m)
                    .allowsHitTesting(false).accessibilityHidden(true)
            }
        }
        .frame(minHeight: 120)
        .background(RoundedRectangle(cornerRadius: Radius.field).fill(Palette.surface))
        .overlay(RoundedRectangle(cornerRadius: Radius.field)
            .strokeBorder(focused ? Palette.accent : Palette.border, lineWidth: focused ? 1.5 : 1))
        .overlay(alignment: .bottomTrailing) {
            if isPrivate {
                Image(systemName: "lock").font(.system(size: 14)).foregroundStyle(Palette.textTertiary)
                    .padding(Space.m).accessibilityLabel("Private")
            }
        }
    }
}

/// Category bar: label, 10pt bar that grows in, value. Stagger with `delay` (70ms by index).
struct ScorXBarRow: View {
    let label: String
    let fraction: Double
    let value: String
    var delay: Double = 0

    var body: some View {
        HStack(spacing: Space.m) {
            Text(label).font(.ssSubhead).foregroundStyle(Palette.textPrimary)
                .frame(width: 96, alignment: .leading).lineLimit(1)
            ScorXProgressBar(fraction: fraction, delay: 0.1 + delay)
            Text(value).font(.ssSubhead.monospacedDigit()).foregroundStyle(Palette.textSecondary)
                .frame(minWidth: 40, alignment: .trailing)
        }
        .frame(minHeight: 32)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(label), \(value)")
    }
}

// MARK: Goal and week parts

/// Vertical stack of `GoalRung`s joined by a 2pt teal line.
struct GoalLadder<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View { VStack(alignment: .leading, spacing: 0) { content } }
}

/// One rung: icon tile on the line, caption, text, optional hero content, chevron when tappable.
struct GoalRung<Extra: View>: View {
    enum Look { case normal, ghost }

    let symbol: String
    let caption: String
    let text: String
    var look: Look = .normal
    var isFirst = false
    var isLast = false
    var onTap: (() -> Void)? = nil
    let extra: Extra

    init(symbol: String, caption: String, text: String, look: Look = .normal, isFirst: Bool = false,
         isLast: Bool = false, onTap: (() -> Void)? = nil, @ViewBuilder extra: () -> Extra) {
        self.symbol = symbol; self.caption = caption; self.text = text; self.look = look
        self.isFirst = isFirst; self.isLast = isLast; self.onTap = onTap; self.extra = extra()
    }

    private var tileSide: CGFloat { Size.iconTile }
    private var topPad: CGFloat { Space.m }

    private var rung: some View {
        HStack(alignment: .top, spacing: Space.m) {
            tile
            VStack(alignment: .leading, spacing: 4) {
                Text(caption).font(.ssMicro).foregroundStyle(Palette.textSecondary)
                Text(text).font(.ssHeadline)
                    .foregroundStyle(look == .ghost ? Palette.textSecondary : Palette.textPrimary)
                    .multilineTextAlignment(.leading)
                extra
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if onTap != nil {
                Image(systemName: "chevron.right").font(.footnote.weight(.semibold))
                    .foregroundStyle(Palette.textTertiary).padding(.top, Space.m)
            }
        }
        .padding(.horizontal, Space.margin)
        .padding(.vertical, topPad)
        .frame(minHeight: Size.minTap)
        .background(alignment: .topLeading) { line }
        .contentShape(Rectangle())
    }

    private var tile: some View {
        ZStack {
            if look == .ghost {
                RoundedRectangle(cornerRadius: Radius.tile)
                    .strokeBorder(Palette.border, style: StrokeStyle(lineWidth: 1.5, dash: [4, 3]))
            } else {
                RoundedRectangle(cornerRadius: Radius.tile).fill(Palette.surface)
            }
            Image(systemName: symbol).font(.system(size: 17))
                .foregroundStyle(look == .ghost ? Palette.textSecondary : Palette.accentText)
        }
        .frame(width: tileSide, height: tileSide)
        .background(Palette.bg)
    }

    /// 2pt accent line at 70%, through the tile centre; stops at the tile centre on the first / last rung.
    private var line: some View {
        GeometryReader { geo in
            let x = Space.margin + tileSide / 2 - 1
            let centre = topPad + tileSide / 2
            Rectangle().fill(Palette.accent.opacity(0.7))
                .frame(width: 2, height: geo.size.height - (isFirst ? centre : 0) - (isLast ? geo.size.height - centre : 0))
                .offset(x: x, y: isFirst ? centre : 0)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }

    var body: some View {
        if let onTap {
            Button(action: onTap) { rung }.buttonStyle(.plain)
                .accessibilityHint("Double tap to change")
        } else {
            rung.accessibilityElement(children: .combine)
        }
    }
}

extension GoalRung where Extra == EmptyView {
    init(symbol: String, caption: String, text: String, look: Look = .normal, isFirst: Bool = false,
         isLast: Bool = false, onTap: (() -> Void)? = nil) {
        self.init(symbol: symbol, caption: caption, text: text, look: look, isFirst: isFirst, isLast: isLast,
                  onTap: onTap, extra: { EmptyView() })
    }
}

/// One phase of a sprint: "Build up, 3 weeks".
struct ScorXPhase: Identifiable, Equatable {
    var id: String { name }
    let name: String
    let weeks: Int
}

/// Proportional phase segments (width ∝ weeks + 2.2). Active = 1.5pt teal outline. Static when `onSelect == nil`.
struct ScorXPhaseStrip: View {
    let phases: [ScorXPhase]
    var active: Int? = nil
    var onSelect: ((Int) -> Void)? = nil

    private let gap: CGFloat = 4

    var body: some View {
        GeometryReader { geo in
            let total = phases.reduce(0) { $0 + Double($1.weeks) + 2.2 }
            let usable = geo.size.width - gap * CGFloat(max(phases.count - 1, 0))
            HStack(spacing: gap) {
                ForEach(Array(phases.enumerated()), id: \.element.id) { i, phase in
                    let width = usable * CGFloat((Double(phase.weeks) + 2.2) / max(total, 1))
                    let on = active == i
                    Button { onSelect?(i) } label: {
                        VStack(spacing: 2) {
                            Text(phase.name).font(.ssMicro.weight(.semibold)).lineLimit(1)
                                .foregroundStyle(on ? Palette.accentText : Palette.textPrimary)
                            Text(phase.weeks == 1 ? "1 wk" : "\(phase.weeks) wks").font(.ssMicro)
                                .foregroundStyle(Palette.textSecondary)
                        }
                        .frame(width: width, height: 52)
                        .background(RoundedRectangle(cornerRadius: Radius.tile).fill(Palette.surface))
                        .overlay(RoundedRectangle(cornerRadius: Radius.tile)
                            .strokeBorder(on ? Palette.accent : .clear, lineWidth: 1.5))
                    }
                    .buttonStyle(.plain)
                    .disabled(onSelect == nil)
                    .accessibilityLabel("\(phase.name), \(phase.weeks) \(phase.weeks == 1 ? "week" : "weeks")")
                    .accessibilityAddTraits(on ? .isSelected : [])
                }
            }
        }
        .frame(height: 52)
    }
}

struct WeekStripDay: Identifiable {
    var id: String { weekday + (label ?? "") }
    let weekday: String
    var type: SessionType? = nil
    var label: String? = nil
    var isToday = false
    var isDone = false
    var isPlanned = false
}

/// Games / Training / Workouts counts under the week strip.
struct WeekStripCounts {
    var games = 0, training = 0, workouts = 0
}

/// Seven `WeekDayCell`s and, optionally, the three counts.
struct WeekStrip: View {
    let days: [WeekStripDay]
    var counts: WeekStripCounts? = nil
    var onSelectDay: ((Int) -> Void)? = nil

    var body: some View {
        VStack(spacing: Space.m) {
            HStack(spacing: 4) {
                ForEach(Array(days.enumerated()), id: \.offset) { i, d in
                    let cell = WeekDayCell(weekday: d.weekday, type: d.type, label: d.label, isToday: d.isToday,
                                           isDone: d.isDone, isPlanned: d.isPlanned)
                    if let onSelectDay {
                        Button { onSelectDay(i) } label: { cell.frame(minHeight: Size.minTap) }.buttonStyle(.plain)
                    } else {
                        cell
                    }
                }
            }
            if let counts {
                HStack(spacing: Space.m) {
                    StatBlock(label: "Games", value: "\(counts.games)")
                    StatBlock(label: "Training", value: "\(counts.training)")
                    StatBlock(label: "Workouts", value: "\(counts.workouts)")
                }
            }
        }
    }
}

// MARK: Celebration, toast, PB

/// Save celebration: tick pops in, 18 squares burst, the hero value rises. Reduce Motion: final state, no burst.
struct SaveCelebration: View {
    let title: String
    var heroValue: String? = nil
    var heroCaption: String? = nil

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var shown = false
    @State private var burst = false

    var body: some View {
        VStack(spacing: Space.l) {
            ZStack {
                if !reduceMotion {
                    ForEach(0..<18, id: \.self) { i in
                        let angle = Double(i) * 20 * .pi / 180
                        let distance: CGFloat = 70 + CGFloat(i % 3) * 16
                        Rectangle().fill(i % 2 == 0 ? Palette.accent : Palette.textPrimary)
                            .frame(width: 6, height: 6)
                            .rotationEffect(.degrees(Double(i) * 33))
                            .offset(x: burst ? cos(angle) * distance : 0, y: burst ? sin(angle) * distance : 0)
                            .opacity(burst ? 0 : 1)
                    }
                }
                Circle().fill(Palette.accent).frame(width: 72, height: 72)
                    .overlay(Image(systemName: "checkmark").font(.system(size: 34, weight: .bold)).foregroundStyle(Palette.onAccent))
                    .scaleEffect(shown || reduceMotion ? 1 : 0.4)
                    .opacity(shown || reduceMotion ? 1 : 0)
            }
            .frame(height: 160)
            Text(title).font(.ssSection).foregroundStyle(Palette.textPrimary).multilineTextAlignment(.center)
            if let heroValue { HeroNumber(value: heroValue, caption: heroCaption) }
        }
        .frame(maxWidth: .infinity)
        .sensoryFeedback(.success, trigger: shown)
        .onAppear {
            guard !reduceMotion else { shown = true; return }
            withAnimation(Motion.pop) { shown = true }
            withAnimation(.easeOut(duration: 1.1)) { burst = true }
        }
        .accessibilityElement(children: .combine)
    }
}

/// Dark pill toast.
struct ScorXToast: View {
    let message: String
    var symbol: String = "checkmark.circle"

    var body: some View {
        HStack(spacing: Space.s) {
            Image(systemName: symbol)
            Text(message).font(.ssSubhead.weight(.semibold))
        }
        .foregroundStyle(Palette.bg)
        .padding(.horizontal, Space.l).frame(minHeight: 44)
        .background(Capsule().fill(Palette.textPrimary))
        .accessibilityElement(children: .combine)
    }
}

extension View {
    /// Shows `ScorXToast` at the bottom for 2.6s whenever `message` is set, then clears it.
    func scorxToast(message: Binding<String?>, symbol: String = "checkmark.circle") -> some View {
        self.overlay(alignment: .bottom) {
            if let text = message.wrappedValue {
                ScorXToast(message: text, symbol: symbol)
                    .padding(.bottom, Space.xxl)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .animation(Motion.standard, value: message.wrappedValue)
        .task(id: message.wrappedValue) {
            guard let text = message.wrappedValue else { return }
            AccessibilityNotification.Announcement(text).post()
            try? await Task.sleep(for: .seconds(2.6))
            if !Task.isCancelled { message.wrappedValue = nil }
        }
    }
}

/// Top-three PB list row: 1 = amber fill, 2 = raised with a ring, 3 = raised.
struct PBRankRow: View {
    let rank: Int
    let title: String
    let value: String
    var date: String? = nil

    var body: some View {
        HStack(spacing: Space.m) {
            Text("\(rank)").font(.ssSubhead.weight(.bold).monospacedDigit())
                .foregroundStyle(rank == 1 ? Palette.onAchieve : Palette.textPrimary)
                .frame(width: 28, height: 28)
                .background(Circle().fill(rank == 1 ? Palette.achieve : Palette.surfaceRaised))
                .overlay(Circle().strokeBorder(rank == 2 ? Palette.textSecondary : .clear, lineWidth: 1.5))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.ssBody).foregroundStyle(Palette.textPrimary)
                if let date { Text(date).font(.ssCaption).foregroundStyle(Palette.textSecondary) }
            }
            Spacer()
            Text(value).font(.ssStat).foregroundStyle(rank == 1 ? Palette.achieveText : Palette.textPrimary)
        }
        .frame(minHeight: 56)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Components for onboarding and game setup (14 Dec 2026)

/// The bottom-bar button for a screen that isn't ready yet: grey, naming what's missing, but still
/// tappable so the caller can jump to the missing answer. Ready = the primary style.
struct ScorXShelfButton: View {
    let title: String
    var ready = true
    var busy = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Space.s) {
                if busy { ProgressView().tint(ready ? Palette.onAccent : Palette.textSecondary) }
                Text(title).multilineTextAlignment(.center)
            }
        }
        .buttonStyle(ShelfStyle(ready: ready))
        .disabled(busy)
    }

    private struct ShelfStyle: ButtonStyle {
        let ready: Bool
        func makeBody(configuration: Configuration) -> some View {
            configuration.label
                .font(.system(.body, weight: .semibold))
                .foregroundStyle(ready ? Palette.onAccent : Palette.textSecondary)
                .padding(.horizontal, Space.l)
                .frame(maxWidth: .infinity, minHeight: Size.primaryButton)
                .background(Capsule().fill(ready ? (configuration.isPressed ? Palette.accentPressed : Palette.accent)
                                                 : Palette.surfaceRaised))
                .scaleEffect(configuration.isPressed ? 0.97 : 1)
        }
    }
}

/// 26pt single-choice mark. A display only: the row around it is the button.
struct ScorXRadio: View {
    let isOn: Bool

    var body: some View {
        ZStack {
            if isOn {
                Circle().fill(Palette.accent)
                Image(systemName: "checkmark").font(.system(size: 13, weight: .bold)).foregroundStyle(Palette.onAccent)
            } else {
                Circle().strokeBorder(Palette.textPrimary, lineWidth: 1.5)
            }
        }
        .frame(width: Size.checkbox, height: Size.checkbox)
        .accessibilityHidden(true)
    }
}

/// Team colour swatches: the presets, then the system picker for any other colour.
struct ScorXSwatchRow: View {
    let title: String
    @Binding var selection: TeamColor

    var body: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            Text(title).font(.ssCaption).foregroundStyle(Palette.textSecondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Space.xs) {
                    ForEach(TeamColor.presetColors, id: \.self) { color in
                        let on = selection == color
                        Button { selection = color } label: {
                            Circle().fill(color.color)
                                .frame(width: 34, height: 34)
                                .overlay(Circle().strokeBorder(Palette.border, lineWidth: 1))
                                .padding(3)
                                .overlay { if on { Circle().strokeBorder(Palette.accent, lineWidth: 2) } }
                                .frame(width: Size.minTap, height: Size.minTap)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(color.displayName)
                        .accessibilityAddTraits(on ? .isSelected : [])
                    }
                    ColorPicker("Custom \(title.lowercased())", selection: Binding(
                        get: { selection.color },
                        set: { if let picked = TeamColor(hex: $0.hexString) { selection = picked } }
                    ), supportsOpacity: false)
                    .labelsHidden()
                    .frame(width: Size.minTap, height: Size.minTap)
                }
            }
            .sensoryFeedback(.selection, trigger: selection)
        }
    }
}
