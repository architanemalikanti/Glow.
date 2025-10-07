import SwiftUI

struct ContentView: View {
    @State private var messageText = ""
    
    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(stops: [
                    .init(color: Color(red: 83/255, green: 226/255, blue: 255/255), location: -0.0208),
                    .init(color: Color(red: 132/255, green: 0/255, blue: 255/255), location: 0.7616),
                    .init(color: Color(red: 255/255, green: 0/255, blue: 136/255), location: 1.5717)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .overlay(
                Image("GlitterBackground")
                    .resizable()
                    .scaledToFill()
                    .opacity(0.9)
                    .ignoresSafeArea()
            )
            
            VStack(spacing: 80) {
                // Text section with your original spacing
                VStack(alignment: .leading, spacing: 30) {
                    Text("hello, i'm glow.")
                        .font(.custom("DMSans-Regular", size: 45))
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true) // 👈 allows wrapping
                        .multilineTextAlignment(.leading)
                    

                    Text("i'm basically chatGPT, just hotter.")
                        .font(.custom("DMSans-Regular", size: 25))
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true) // 👈 allows wrapping
                        .multilineTextAlignment(.leading)
                
                    Text("gonna need your name to get you onboarded.")
                        .font(.custom("DMSans-Regular", size: 25))
                        .foregroundColor(.white)
                        .fixedSize(horizontal: false, vertical: true) // 👈 allows wrapping
                        .multilineTextAlignment(.leading)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 25) // Changed from .padding(.leading, 25)
                
                // Buttons section - centered
                VStack(spacing: 15) {
                    GlassButton(title: "who are you") {
                        print("pressed who are you")
                    }
                    GlassButton(title: "how does glow work") {
                        print("pressed how does glow work")
                    }
                    GlassButton(title: "matcha cafes in SF") {
                        print("pressed matcha cafes")
                    }
                }
                
                Spacer()
                
                // Chat input bar at bottom
                ZStack(alignment: .trailing) {
                    RoundedRectangle(cornerRadius: 30)
                        .fill(.ultraThinMaterial)
                        .opacity(0.5)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .strokeBorder(
                                    LinearGradient(
                                        colors: [
                                            Color.white.opacity(0.6),
                                            Color.white.opacity(0.3),
                                            Color.white.opacity(0.05)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ),
                                    lineWidth: 1.5
                                )
                        )
                        .frame(height: 56)
                        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)

                    HStack {
                        TextField("", text: $messageText, prompt: Text("drop the lore queen...")
                            .font(.custom("DMSans-Regular", size: 18))
                            .foregroundColor(.white.opacity(0.5)))
                            .foregroundColor(.white)
                            .font(.custom("DMSans-Regular", size: 18))
                            .padding(.leading, 24)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                            .animation(.easeOut(duration: 0.3), value: messageText)

                        Button {
                            print("Send tapped: \(messageText)")
                        } label: {
                            ZStack {
                                Circle()
                                    .fill(.thinMaterial)
                                    .opacity(0.3)
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Circle()
                                            .strokeBorder(Color.white.opacity(0.4), lineWidth: 1.5)
                                    )

                                Image(systemName: "arrow.up")
                                    .foregroundColor(.white)
                                    .font(.system(size: 18, weight: .semibold))
                            }
                        }
                        .padding(.trailing, 6)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 20)

                .padding(.horizontal, 16)
                .padding(.bottom, 20)
            }
            .padding(.top, 72)
            .keyboardAwarePadding() // 👈 add this
        }
    }
}

// Extension for placeholder
extension View {
    func placeholder<Content: View>(
        when shouldShow: Bool,
        alignment: Alignment = .leading,
        @ViewBuilder placeholder: () -> Content) -> some View {
        
        ZStack(alignment: alignment) {
            placeholder().opacity(shouldShow ? 1 : 0)
            self
        }
    }
}

// MARK: - Keyboard height helper
extension View {
    func keyboardAwarePadding() -> some View {
        self.modifier(KeyboardAwareModifier())
    }
}

struct KeyboardAwareModifier: ViewModifier {
    @State private var keyboardHeight: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .padding(.bottom, keyboardHeight)
            .animation(.easeOut(duration: 0.3), value: keyboardHeight)
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillShowNotification)) { notification in
                if let frame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect {
                    withAnimation(.easeOut(duration: 0.3)) {
                        keyboardHeight = frame.height - 20 // tweak offset to taste
                    }
                }
            }
            .onReceive(NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)) { _ in
                withAnimation(.easeOut(duration: 0.3)) {
                    keyboardHeight = 0
                }
            }
    }
}


#Preview {
    ContentView()
}
