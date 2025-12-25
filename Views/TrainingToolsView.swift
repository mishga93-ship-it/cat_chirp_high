//
//  TrainingView.swift
//  PurrSync
//
//  Training tools: Variable Frequency Whistle
//

import SwiftUI

struct TrainingToolsView: View {
    @StateObject private var toneGenerator = ToneGenerator.shared
    @State private var sliderValue: Double = 0.5
    @State private var isWhistlePressed = false
    
    var body: some View {
        ZStack {
            // Background
            Color(hex: "121212")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 40) {
                    // Header
                    header
                        .padding(.top, 20)
                    
                    // Whistle section
                    whistleSection
                        .padding(.horizontal, 30)
                    
                    Spacer(minLength: 120)
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            // Initialize slider from tone generator
            sliderValue = toneGenerator.sliderValue
        }
        .onDisappear {
            // Stop tone when leaving screen
            toneGenerator.stop()
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
        VStack(spacing: 8) {
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 50))
                .foregroundColor(Color(hex: "00D4FF"))
                .shadow(color: Color(hex: "00D4FF").opacity(0.5), radius: 20)
            
            Text("Training")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            
            Text("Variable Frequency Whistle")
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
    }
    
    // MARK: - Whistle Section
    
    private var whistleSection: some View {
        VStack(spacing: 24) {
            // Title
            HStack {
                Image(systemName: "waveform")
                    .font(.system(size: 20))
                    .foregroundColor(Color(hex: "00D4FF"))
                
                Text("Tone Generator")
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Spacer()
                
                // Playing indicator
                if toneGenerator.isPlaying {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 12, height: 12)
                        .shadow(color: .green, radius: 5)
                }
            }
            
            // Description
            Text("Generate a sine wave tone from 600 Hz to 20 kHz. Higher frequencies (15+ kHz) are in the ultrasonic range that cats can hear.")
                .font(.system(size: 14, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
                .frame(maxWidth: .infinity, alignment: .leading)
            
            // Frequency display
            VStack(spacing: 8) {
                Text("Frequency")
                    .font(.system(size: 14, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.5))
                
                Text(toneGenerator.frequencyDisplay)
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(Color(hex: "00D4FF"))
                    .shadow(color: Color(hex: "00D4FF").opacity(0.3), radius: 10)
                
                // Hz value
                Text(String(format: "%.0f Hz", toneGenerator.frequency))
                    .font(.system(size: 16, weight: .medium, design: .monospaced))
                    .foregroundColor(.white.opacity(0.6))
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(hex: "1A1A1A"))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(
                                toneGenerator.isPlaying ? Color(hex: "00D4FF").opacity(0.5) : Color.white.opacity(0.1),
                                lineWidth: toneGenerator.isPlaying ? 2 : 1
                            )
                    )
            )
            
            // Frequency slider
            VStack(spacing: 12) {
                HStack {
                    Text("600 Hz")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.4))
                    
                    Spacer()
                    
                    Text("20 kHz")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.4))
                }
                
                Slider(value: $sliderValue, in: 0...1)
                    .accentColor(Color(hex: "00D4FF"))
                    .onChange(of: sliderValue) { newValue in
                        toneGenerator.setFrequencyFromSlider(newValue)
                        FelineAudioController.shared.triggerLightHaptic()
                    }
                
                // Frequency zone indicator
                HStack {
                    Text(frequencyZone)
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundColor(frequencyZoneColor)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 4)
                        .background(
                            Capsule()
                                .fill(frequencyZoneColor.opacity(0.2))
                        )
                    
                    Spacer()
                }
            }
            .padding(20)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(hex: "1A1A1A"))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color(hex: "00D4FF").opacity(0.3), lineWidth: 1)
                    )
            )
            
            // Play button (Hold to play)
            VStack(spacing: 8) {
                Button(action: {}) {
                    HStack(spacing: 12) {
                        Image(systemName: isWhistlePressed ? "speaker.wave.3.fill" : "speaker.wave.2.fill")
                            .font(.system(size: 24))
                        
                        Text(isWhistlePressed ? "Playing..." : "Hold to Play")
                            .font(.system(size: 18, weight: .bold, design: .rounded))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(
                                LinearGradient(
                                    colors: isWhistlePressed ? [
                                        Color(hex: "00FF88"),
                                        Color(hex: "00D4FF")
                                    ] : [
                                        Color(hex: "00D4FF"),
                                        Color(hex: "0080FF")
                                    ],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                    )
                    .shadow(color: (isWhistlePressed ? Color(hex: "00FF88") : Color(hex: "00D4FF")).opacity(0.5), radius: 20, x: 0, y: 10)
                    .scaleEffect(isWhistlePressed ? 0.98 : 1.0)
                }
                .buttonStyle(PlainButtonStyle())
                .simultaneousGesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { _ in
                            if !isWhistlePressed {
                                isWhistlePressed = true
                                toneGenerator.start()
                                FelineAudioController.shared.triggerMediumHaptic()
                            }
                        }
                        .onEnded { _ in
                            isWhistlePressed = false
                            toneGenerator.stop()
                            FelineAudioController.shared.triggerLightHaptic()
                        }
                )
                
                Text("Press and hold to generate tone")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.4))
            }
            
            // Toggle button (alternative)
            Button(action: {
                toneGenerator.toggle()
                FelineAudioController.shared.triggerMediumHaptic()
            }) {
                HStack(spacing: 12) {
                    Image(systemName: toneGenerator.isPlaying ? "stop.fill" : "play.fill")
                        .font(.system(size: 20))
                    
                    Text(toneGenerator.isPlaying ? "Stop Tone" : "Toggle Tone")
                        .font(.system(size: 16, weight: .semibold, design: .rounded))
                }
                .foregroundColor(toneGenerator.isPlaying ? .white : .white.opacity(0.8))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(toneGenerator.isPlaying ? Color.red.opacity(0.8) : Color(hex: "2A2A2A"))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.white.opacity(0.1), lineWidth: 1)
                        )
                )
            }
            .buttonStyle(PlainButtonStyle())
        }
    }
    
    // MARK: - Helpers
    
    private var frequencyZone: String {
        let freq = toneGenerator.frequency
        if freq < 2000 {
            return "Low (Human range)"
        } else if freq < 8000 {
            return "Mid (Human range)"
        } else if freq < 15000 {
            return "High (Human limit)"
        } else {
            return "Ultrasonic (Cat hearing)"
        }
    }
    
    private var frequencyZoneColor: Color {
        let freq = toneGenerator.frequency
        if freq < 2000 {
            return Color.green
        } else if freq < 8000 {
            return Color.yellow
        } else if freq < 15000 {
            return Color.orange
        } else {
            return Color(hex: "00D4FF")
        }
    }
}

struct TrainingToolsView_Previews: PreviewProvider {
    static var previews: some View {
        TrainingToolsView()
    }
}
