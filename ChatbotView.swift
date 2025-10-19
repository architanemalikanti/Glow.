import SwiftUI

struct ChatbotView: View {
    var user_message: String
    @State private var botMessage: String? = nil
    @State private var userInput: String = ""
    @State private var sessionID = UUID().uuidString
    @State private var messages: [ChatMessage] = []
    @FocusState private var isInputFocused: Bool



    var body: some View {
        ZStack {
            // MARK: Background
            LinearGradient(
                colors: [.pink, .purple],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        
            VStack {
                ScrollView {
                    VStack(spacing: 25) {
                        ForEach(messages) { msg in
                            if msg.isUser {
                                HStack {
                                    Spacer()
                                    Text(msg.text)
                                        .font(.custom("DMSans-Regular", size: 17))
                                        .foregroundColor(.white)
                                        .padding(.horizontal, 20)
                                        .padding(.vertical, 15)
                                        .background(liquidGlassBubble)
                                        .frame(maxWidth: 280, alignment: .trailing)
                                }
                                .padding(.horizontal, 16)
                            } else {
                                HStack {
                                    Spacer()
                                    Text(msg.text)
                                        .font(.custom("DMSans-Regular", size: 17))
                                        .foregroundColor(.white)
                                        .multilineTextAlignment(.leading)
                                        .padding(.leading, 15)
                                        .padding(.trailing, 25)
                                        .padding(.vertical, 10)
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                    Spacer(minLength: 0)
                                }
                                
                            }
                        }
                        
                    }
                    .padding(.top, 60)
                }
                .scrollIndicators(.hidden)

                // MARK: Chat input bar
                chatBar
            }
        }
        .onTapGesture {
            isInputFocused = false // 👈 hides keyboard
        }
        .onAppear {
            sessionID = generateRedisKey()
            
            // this makes the first user message show up immediately
            messages.append(ChatMessage(text: user_message, isUser: true))
            
            //then fetch the bot's reply.
            fetchBotReply(for: user_message)
        }
    }

    // MARK: - Chat input bar
    private var chatBar: some View {
        ZStack(alignment: .trailing) {
            RoundedRectangle(cornerRadius: 30)
                .fill(.white)
                .opacity(0.1)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .strokeBorder(
                            LinearGradient(
                                colors: [
                                    Color.pink.opacity(0.01),
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
                .frame(height: 56)
                
            HStack {
                TextField("", text: $userInput, prompt: Text("ok drop the lore queen")
                    .font(.custom("DMSans-Regular", size: 18))
                    .foregroundColor(.white.opacity(0.5)))
                    .foregroundColor(.white)
                    .font(.custom("DMSans-Regular", size: 18))
                    .padding(.leading, 24)
                    .focused($isInputFocused)

                Button {
                    guard !userInput.isEmpty else { return }
                    let currentMessage = userInput
                    messages.append(ChatMessage(text: currentMessage,                              isUser: true))

                    userInput = ""
                    fetchBotReply(for: currentMessage)
                } label: {
                    ZStack {
                        Circle()
                            .fill(.white)
                            .opacity(0.2)
                            .frame(width: 44, height: 44)
                            .overlay(
                                Circle()
                                    .strokeBorder(Color.pink.opacity(0.1), lineWidth: 1.5)
                            )
                        Image(systemName: "arrow.up")
                            .foregroundColor(.white)
                            .font(.system(size: 18, weight: .semibold))
                    }
                }
                .padding(.trailing, 5)
            }
        }
        .contentShape(Rectangle()) // makes the entire bar tappable
        .onTapGesture {
            isInputFocused = true
        }
        .padding(.horizontal, 16)
        .padding(.bottom, 20)
    }

    // MARK: - Network call
    private func fetchBotReply(for message: String) {
        NetworkManager.shared.sendMessageOnboard(message, sessionID: sessionID) { response in
            guard let response = response else { return }

            withAnimation(.easeInOut(duration: 0.6)) {
                botMessage = response.bot_message
                messages.append(ChatMessage(text: response.bot_message, isUser: false))
            }

            // when onboarding completes, transition out
            if response.onboarding_completed == "OnboardingCompleted" {
                // clear local chat memory
                messages.removeAll()
                userInput = ""
                botMessage = nil
                
                //delete redis key on backend
                deleteRedisKey(response.session_id)
                
                // go to analysis screen
                navigateToAnalysisView()
            }
        }
    }

    // MARK: - Helpers
    func generateRedisKey() -> String {
        let characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
        let randomPart = String((0..<10).compactMap { _ in characters.randomElement() })
        return "session:\(randomPart)"
    }

    
    private func deleteRedisKey(_ sessionID: String) {
        print("🧹 Deleting Redis key for \(sessionID)")
        // optional: make a request to backend to clear session
    }

    private func navigateToAnalysisView() {
        print("✨ Onboarding complete — move to analysis view")
        // TODO: trigger navigation to next screen
    }

    // MARK: - Liquid glass bubble
    private var liquidGlassBubble: some View {
        RoundedRectangle(cornerRadius: 30)
            .fill(.white)
            .opacity(0.1)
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
            .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}
struct ChatMessage: Identifiable, Codable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

#Preview {
    ChatbotView(user_message: "higlow im so sad today its crazy how the uniq")
}
