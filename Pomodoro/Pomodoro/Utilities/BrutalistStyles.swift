import SwiftUI

enum BrutalistStyle {
    static let borderWidth: CGFloat = 3
    static let spacing: CGFloat = 16
    static let largeSpacing: CGFloat = 32
    static let minTouchTarget: CGFloat = 44

    static let primaryBackground = Color.white
    static let secondaryBackground = Color.black
    static let primaryText = Color.black
    static let secondaryText = Color.white
}

struct BrutalistButtonStyle: ButtonStyle {
    var isLarge: Bool = false
    var inverted: Bool = false

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(isLarge ? .title : .body, design: .monospaced).bold())
            .foregroundColor(inverted ? BrutalistStyle.primaryText : BrutalistStyle.secondaryText)
            .frame(maxWidth: .infinity)
            .frame(minHeight: isLarge ? 80 : BrutalistStyle.minTouchTarget)
            .background(inverted ? BrutalistStyle.primaryBackground : BrutalistStyle.secondaryBackground)
            .overlay(
                Rectangle()
                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
            )
            .opacity(configuration.isPressed ? 0.8 : 1.0)
    }
}

struct BrutalistSecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(.body, design: .monospaced).bold())
            .foregroundColor(BrutalistStyle.primaryText)
            .frame(maxWidth: .infinity)
            .frame(minHeight: BrutalistStyle.minTouchTarget)
            .background(BrutalistStyle.primaryBackground)
            .overlay(
                Rectangle()
                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
            )
            .opacity(configuration.isPressed ? 0.6 : 1.0)
    }
}

struct BrutalistCard: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(BrutalistStyle.primaryBackground)
            .overlay(
                Rectangle()
                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
            )
    }
}

struct BrutalistTextField: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.system(.body, design: .monospaced))
            .foregroundColor(BrutalistStyle.primaryText)
            .padding(BrutalistStyle.spacing)
            .background(BrutalistStyle.primaryBackground)
            .overlay(
                Rectangle()
                    .stroke(BrutalistStyle.primaryText, lineWidth: BrutalistStyle.borderWidth)
            )
    }
}

extension View {
    func brutalistCard() -> some View {
        modifier(BrutalistCard())
    }

    func brutalistTextField() -> some View {
        modifier(BrutalistTextField())
    }
}
