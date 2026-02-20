import SwiftUI

extension View {
    /// Wraps the view in an animated dashed-circle drop zone overlay.
    public func dropzone() -> some View {
        modifier(DropzoneViewModifier())
    }
}

public struct DropzoneViewModifier: ViewModifier {
    @State private var isDropping: Bool = true

    public init() {}

    public func body(content: Content) -> some View {
        content
            .background(
                Circle()
                    .stroke(style: StrokeStyle(lineWidth: 6, lineCap: .round, dash: [18, 24]))
                    .modifier(RotationAnimationModifier())
                    .modifier(BlinkAnimationModifier())
                    .background(
                        ZStack {
                            Circle()
                                .fill(Color.accentColor.opacity(0.2))

                            Circle()
                                .fill(Color.accentColor.opacity(0.2))
                                .shadow(color: Color.accentColor, radius: 30)
                                .padding(10)
                                .modifier(BlinkAnimationModifier())
                        }
                    )
                    .foregroundColor(Color.accentColor)
                    .padding(5)
                    .opacity(isDropping ? 1 : 0)
                    .animation(.spring(), value: isDropping)
            )
    }
}

struct RotationAnimationModifier: ViewModifier {
    @State private var angle: Double = 0

    func body(content: Content) -> some View {
        content
            .rotationEffect(.degrees(angle))
            .onAppear {
                withAnimation(.linear(duration: 8).repeatForever(autoreverses: false)) {
                    angle = 360
                }
            }
    }
}

struct BlinkAnimationModifier: ViewModifier {
    private let animation = Animation.easeInOut(duration: 0.8).repeatForever(autoreverses: true)
    @State private var isActive = false

    func body(content: Content) -> some View {
        content
            .opacity(isActive ? 1 : 0)
            .onAppear {
                withAnimation(animation) {
                    isActive.toggle()
                }
            }
    }
}
