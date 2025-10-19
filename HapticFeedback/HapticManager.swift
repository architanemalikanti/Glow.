import CoreHaptics
import Foundation

class HapticManager {
    private var engine: CHHapticEngine?
    
    init() {
        prepareHaptics()
    }
    
    private func prepareHaptics() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }
        do {
            engine = try CHHapticEngine()
            try engine?.start()
        } catch {
            print("Haptic engine error: \(error.localizedDescription)")
        }
    }
    
    func playDyingHaptic() {
        guard CHHapticEngine.capabilitiesForHardware().supportsHaptics else { return }

        let duration: TimeInterval = 5.0

        let event = CHHapticEvent(
            eventType: .hapticContinuous,
            parameters: [
                CHHapticEventParameter(parameterID: .hapticIntensity, value: 0.8),
                CHHapticEventParameter(parameterID: .hapticSharpness, value: 0.5)
            ],
            relativeTime: 0,
            duration: duration
        )

        let controlPoints: [CHHapticParameterCurve.ControlPoint] = stride(from: 0.0, to: duration, by: 0.05).map { time in
            let normalizedTime = time / duration
            let value = 0.9 * pow(5, -normalizedTime * 2.5)
            return CHHapticParameterCurve.ControlPoint(relativeTime: time, value: Float(max(value, 0.01)))
        }

        let parameterCurve = CHHapticParameterCurve(
            parameterID: .hapticIntensityControl,
            controlPoints: controlPoints,
            relativeTime: 0
        )

        do {
            let pattern = try CHHapticPattern(events: [event], parameterCurves: [parameterCurve])
            let player = try engine?.makePlayer(with: pattern)
            try player?.start(atTime: 0)
        } catch {
            print("Failed to create or play haptic pattern: \(error.localizedDescription)")
        }
    }
}
