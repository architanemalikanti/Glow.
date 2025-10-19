import SwiftUI

struct ContentView: View {
    @State private var messageText = ""
    @State private var showChatbotView = false
    @State private var submittedMessage = ""
    private let hapticManager = HapticManager() // Add this line

    var body: some View {
        ZStack {
            // MARK: Shared background that persists through transition
            LinearGradient(
                gradient: Gradient(stops: [
                    .init(color: Color(red: 83/255, green: 226/255, blue: 255/255), location: -0.208),
                    .init(color: Color(red: 132/255, green: 0/255, blue: 255/255), location: 0.7616),
                    .init(color: Color(red: 255/255, green: 0/255, blue: 136/255), location: 1.517)
                ]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            .overlay(
                Image("GlitterBackground")
                    .resizable()
                    .scaledToFill()
                    .opacity(0.85)
                    .ignoresSafeArea()
            )

            // MARK: Switching between views (overlay animation)
            ZStack {
                if !showChatbotView {
                    onboardingView
                        .transition(.opacity) // crossfade instead of slide
                } else {
                    ChatbotView(user_message: submittedMessage)
                        .transition(.opacity)
                }
            }
        }
        .animation(.easeInOut(duration: 1.0), value: showChatbotView)
    }

    // MARK: - Onboarding View Content
    var onboardingView: some View {
        VStack {
            ScrollView {
                VStack(spacing: 80) {
                    // MARK: Intro text
                    VStack(alignment: .leading, spacing: 30) {
                        TypingInlineText(
                            sentences: [
                                "hello, i'm glow.",
                                "i'm basically chatGPT, just hotter.",
                                "gonna need your name to get you onboarded."
                            ],
                            fontSize: 45
                        )
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 25)

                    // MARK: Glass buttons
                    VStack(spacing: 15) {
                        GlassButton(title: "who are you") {
                
                            triggerChat(with: "who are you")
                        }
                        GlassButton(title: "how does glow work") {
                    
                            triggerChat(with: "how does glow work")
                        }
                        GlassButton(title: "matcha cafes in SF") {
                            triggerChat(with: "matcha cafes in SF")
                        }
                    }
                    .padding(.bottom, 80)
                }
                .padding(.top, 72)
            }
            .scrollIndicators(.hidden)

            // MARK: Chat input bar
            chatBar
        }
    }
    // MARK: - Helper Function
    func triggerChat(with presetMessage: String) {
        submittedMessage = presetMessage
        withAnimation(.easeInOut(duration: 1.0)) {
            showChatbotView = true
        }
    }
    
    // MARK: - Chat Input Bar
    var chatBar: some View {
        ZStack(alignment: .trailing) {
            RoundedRectangle(cornerRadius: 30)
                .fill(.white)
                .opacity(0.12)
                .overlay(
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

                Button {
                    guard !messageText.isEmpty else { return }

                    // MARK: 🔊 Cinematic haptic feedback
                    hapticManager.playDyingHaptic() // Use this instead

                    // MARK: Pass message to chatbot
                    submittedMessage = messageText
                    messageText = ""

                    // Smooth transition to ChatbotView
                    withAnimation(.easeInOut(duration: 1.0)) {
                        showChatbotView = true
                    }

                } label: {
                    ZStack {
                        Circle()
                            .fill(.white)
                            .opacity(0.1)
                            .frame(width: 44, height: 44)
                            .overlay(
                                Circle()
                                    .strokeBorder(Color.white.opacity(0.1), lineWidth: 1.5)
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
    }

}



#Preview {
    ContentView()
}
