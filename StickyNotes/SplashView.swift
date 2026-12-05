import SwiftUI

struct SplashView: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var showNotes = false
    @State private var threadProgress: CGFloat = 0
    @State private var showTitle = false

    var body: some View {
        ZStack {
            Color("LaunchBackground")
                .ignoresSafeArea()

            VStack(spacing: 22) {
                SplashIconGraphic(
                    showNotes: showNotes,
                    threadProgress: threadProgress
                )
                .frame(width: 118, height: 118)
                .shadow(color: Color.black.opacity(0.14), radius: 18, x: 0, y: 10)

                Text("Sticky Notes")
                    .font(.system(size: 26, weight: .bold, design: .rounded))
                    .tracking(-0.4)
                    .foregroundStyle(.primary)
                    .opacity(showTitle ? 1 : 0)
                    .offset(y: showTitle ? 0 : 8)
            }
        }
        .onAppear {
            if reduceMotion {
                showNotes = true
                threadProgress = 1
                showTitle = true
            } else {
                withAnimation(.spring(response: 0.55, dampingFraction: 0.78)) {
                    showNotes = true
                }
                withAnimation(.easeInOut(duration: 0.48).delay(0.22)) {
                    threadProgress = 1
                }
                withAnimation(.easeOut(duration: 0.4).delay(0.32)) {
                    showTitle = true
                }
            }
        }
    }
}

private struct SplashIconGraphic: View {
    let showNotes: Bool
    let threadProgress: CGFloat

    var body: some View {
        GeometryReader { geo in
            let s = min(geo.size.width, geo.size.height)
            let scale = s / 1024.0

            ZStack {
                RoundedRectangle(cornerRadius: s * 0.225, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.980, green: 0.969, blue: 0.941), Color(red: 0.918, green: 0.890, blue: 0.824)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )

                // Top-left sunlit yellow sticky
                RoundedRectangle(cornerRadius: 68 * scale, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 1.0, green: 0.914, blue: 0.490), Color(red: 0.980, green: 0.800, blue: 0.082)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 408 * scale, height: 408 * scale)
                    .position(x: (148 + 204) * scale, y: (176 + 204) * scale)
                    .shadow(color: Color.black.opacity(0.14), radius: 10 * scale, x: 0, y: 12 * scale)
                    .scaleEffect(showNotes ? 1 : 0.82)
                    .opacity(showNotes ? 1 : 0)

                // Bottom-right sky-blue sticky
                RoundedRectangle(cornerRadius: 68 * scale, style: .continuous)
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.576, green: 0.773, blue: 0.992), Color(red: 0.231, green: 0.510, blue: 0.965)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .frame(width: 408 * scale, height: 408 * scale)
                    .position(x: (468 + 204) * scale, y: (446 + 204) * scale)
                    .shadow(color: Color.black.opacity(0.14), radius: 10 * scale, x: 0, y: 12 * scale)
                    .scaleEffect(showNotes ? 1 : 0.82)
                    .opacity(showNotes ? 1 : 0)

                // Signature crimson thread arc
                ThreadArcShape()
                    .trim(from: 0, to: threadProgress)
                    .stroke(
                        Color(red: 0.882, green: 0.114, blue: 0.282),
                        style: StrokeStyle(lineWidth: 26 * scale, lineCap: .round)
                    )

                // Ruby pins
                RubyPinDot(diameter: 92 * scale)
                    .position(x: 352 * scale, y: 222 * scale)
                    .scaleEffect(showNotes ? 1 : 0.5)
                    .opacity(showNotes ? 1 : 0)

                RubyPinDot(diameter: 92 * scale)
                    .position(x: 672 * scale, y: 492 * scale)
                    .scaleEffect(showNotes ? 1 : 0.5)
                    .opacity(showNotes ? 1 : 0)
            }
            .clipShape(RoundedRectangle(cornerRadius: s * 0.225, style: .continuous))
        }
    }
}

private struct ThreadArcShape: Shape {
    func path(in rect: CGRect) -> Path {
        let sx = rect.width / 1024.0
        let sy = rect.height / 1024.0
        var path = Path()
        path.move(to: CGPoint(x: 352 * sx, y: 222 * sy))
        path.addQuadCurve(
            to: CGPoint(x: 672 * sx, y: 492 * sy),
            control: CGPoint(x: 496 * sx, y: 470 * sy)
        )
        return path
    }
}

private struct RubyPinDot: View {
    let diameter: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 1.0, green: 0.412, blue: 0.380),
                            Color(red: 0.882, green: 0.114, blue: 0.282),
                            Color(red: 0.624, green: 0.071, blue: 0.224)
                        ],
                        center: UnitPoint(x: 0.35, y: 0.30),
                        startRadius: 0,
                        endRadius: diameter * 0.65
                    )
                )
            Circle()
                .fill(Color.white.opacity(0.45))
                .frame(width: diameter * 0.28, height: diameter * 0.28)
                .offset(x: -diameter * 0.15, y: -diameter * 0.17)
        }
        .frame(width: diameter, height: diameter)
    }
}

#Preview {
    SplashView()
}
