import SwiftUI


struct GlassButton: View {
    let title: String
    let action: () -> Void
    @State private var isPressed = false
    private let hapticManager = HapticManager()
    
    var body: some View {
        Button(action: {
            hapticManager.playDyingHaptic()
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                isPressed = true
            }
            action()
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                    isPressed = false
                }
            }
        }) {
            Text(title)
                .font(.custom("DMSans-Regular", size: 17))
                .foregroundColor(.white)
                .padding(.horizontal, 32)
                .padding(.vertical, 16)
                .background(
                    ZStack {
                        // 🌫️ Frosted glass material background
                        RoundedRectangle(cornerRadius: 30)
                            //.blur(radius: 200)
                            
                            .fill(.white)
                            .opacity(0.1) // makes it a bit more visible
                        
                        // ✨ Gradient border for subtle glow
                        RoundedRectangle(cornerRadius: 30)
                            .strokeBorder(
                                LinearGradient(
                                    colors: [
                                        
                                    ],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1.5
                            )
                    }
                )
                .shadow(color: Color.white.opacity(0.1), radius: 10, x: 0, y: 5)
                .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

func bulletTrainHaptic() {
    let generator = UIImpactFeedbackGenerator(style: .rigid)
    generator.prepare()

    let duration: Double = 1.0   // total time
    let pulses = 400             // total impacts
    let interval = duration / Double(pulses)
    

    for i in 0..<pulses {
        let t = Double(i) / Double(pulses)
        // make intensity ramp up and down like acceleration → glide → slow down
        let raw = 1 - exp(-4 * t)
        let intensity = CGFloat(0.2 + 0.8 * raw)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * interval) {
            generator.impactOccurred(intensity: intensity)
        }
    }
}

// Demo View
struct HiView: View {
    var body: some View {
        ZStack {
            // Background with gradient
            LinearGradient(
                colors: [
                    Color(red: 0.3, green: 0.4, blue: 1),
                    Color(red: 0.6, green: 0.3, blue: 0.8)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                GlassButton(title: "who are you") {
                    print("Button tapped!")
                }
                
                GlassButton(title: "how does glow work") {
                    print("Get Started tapped!")
                }
                
                GlassButton(title: "matcha cafes in sf") {
                    print("Continue tapped!")
                }
            }
        }
    }
}

#Preview {
    HiView()
}
