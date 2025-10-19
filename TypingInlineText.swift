import SwiftUI

struct TypingInlineText: View {
    let sentences: [String]       // 👈 You can pass any sentences
    let fontSize: CGFloat         // 👈 Customize font size
    
    @State private var displayedText = ""
    @State private var currentSentenceIndex = 0
    
    var body: some View {
        Text(displayedText)
            .font(.custom("DMSans-Regular", size: fontSize))
            .foregroundColor(.white)
            .onAppear {
                playTypingAnimation()
            }
    }
    
    private func playTypingAnimation() {
        guard currentSentenceIndex < sentences.count else { return }
        let sentence = sentences[currentSentenceIndex]
        displayedText = ""
        
        // Type forward
        for (i, char) in sentence.enumerated() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(i) * 0.05) {
                displayedText.append(char)
                UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                if i == sentence.count - 1 {
                    // Pause before backspacing
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                        backspaceText()
                    }
                }
            }
        }
    }
    
    private func backspaceText() {
        for i in (0..<displayedText.count).reversed() {
            DispatchQueue.main.asyncAfter(deadline: .now() + Double(displayedText.count - i) * 0.03) {
                displayedText = String(displayedText.prefix(i))
                if i == 0 {
                    // Move to next sentence
                    currentSentenceIndex += 1
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                        playTypingAnimation()
                    }
                }
            }
        }
    }
}

#Preview {
    ZStack {
        Color.black.ignoresSafeArea()
        TypingInlineText(
            sentences: [
                "hello, i'm glow.",
                "i'm basically chatGPT, just hotter.",
                "gonna need your name to get you onboarded."
            ],
            fontSize: 25
        )
    }
}
