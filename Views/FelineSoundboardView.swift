//
//  SoundboardView.swift
//  PurrSync
//
//  Emotional sounds grid (Soundboard)
//

import SwiftUI

struct FelineSoundboardView: View {
    @ObservedObject private var audioManager = FelineAudioController.shared
    
    // Cat sounds with custom icons (cat1-cat15)
    let sounds: [(icon: String, title: String, color: String, id: String)] = [
        ("cat1", "Purr", "9D4EDD", "purr"),
        ("cat2", "Purr Gentle", "C77DFF", "purr_gentle"),
        ("cat3", "Hiss", "FF0080", "hiss"),
        ("cat4", "Hiss Short", "FF4D80", "hiss_short"),
        ("cat5", "Chirp", "00D4FF", "chirp"),
        ("cat6", "Chirp High", "00B8FF", "chirp_high"),
        ("cat7", "Trill", "E0AAFF", "trill"),
        ("cat8", "Trill Long", "D4A5FF", "trill_long"),
        ("cat9", "Yowl", "FF6B6B", "yowl"),
        ("cat10", "Yowl Short", "FF8E8E", "yowl_short"),
        ("cat11", "Meow Short", "FFD700", "meow_short"),
        ("cat12", "Meow Medium", "FFC107", "meow_medium"),
        ("cat13", "Meow Loud", "FF9800", "meow_loud"),
        ("cat14", "Meow Happy", "4CAF50", "meow_happy"),
        ("cat15", "Meow Angry", "F44336", "meow_angry")
    ]
    
    @State private var activeSoundID: String? = nil
    
    let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]
    
    var body: some View {
        ZStack {
            // Background
            Color(hex: "121212")
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    header
                        .padding(.top, 20)
                    
                    // Sound grid
                    LazyVGrid(columns: columns, spacing: 20) {
                        ForEach(sounds, id: \.id) { sound in
                            FelineSoundButton(
                                icon: sound.icon,
                                title: sound.title,
                                color: Color(hex: sound.color),
                                isActive: activeSoundID == sound.id,
                                action: {
                                    handleSoundSelection(id: sound.id)
                                }
                            )
                        }
                    }
                    .padding(.horizontal, 20)
                    
                    // Info text
                    if audioManager.isLooping {
                        Text("Tap Purr again to stop")
                            .font(.system(size: 14, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.top, 10)
                    }
                    
                    Spacer(minLength: 60)
                }
            }
        }
        .preferredColorScheme(.dark)
        .onDisappear {
            // FIX: Stop all audio when leaving this screen (switching tabs)
            audioManager.stopAllSounds()
            activeSoundID = nil
        }
    }
    
    private func handleSoundSelection(id: String) {
        if activeSoundID == id {
            activeSoundID = nil
            audioManager.stopLoopingSound()
        } else {
            activeSoundID = id
            
            switch id {
            case "purr": audioManager.playPurr()
            case "purr_gentle": audioManager.playPurrGentle()
            case "hiss": audioManager.playHiss()
            case "hiss_short": audioManager.playHissShort()
            case "chirp": audioManager.playChirp()
            case "chirp_high": audioManager.playChirpHigh()
            case "trill": audioManager.playTrill()
            case "trill_long": audioManager.playTrillLong()
            case "yowl": audioManager.playYowl()
            case "yowl_short": audioManager.playYowlShort()
            case "meow_short": audioManager.playMeowShort()
            case "meow_medium": audioManager.playMeowMedium()
            case "meow_loud": audioManager.playMeowLoud()
            case "meow_happy": audioManager.playMeowHappy()
            case "meow_angry": audioManager.playMeowAngry()
            default: break
            }
            
            let loopingSounds = ["purr", "purr_gentle"]
            if !loopingSounds.contains(id) {
                // Keep active state until another card is selected or section exited
                // Removed auto-reset after 1.0s
            }
        }
    }
    
    // MARK: - Header
    
    private var header: some View {
        VStack(spacing: 8) {
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(Color(hex: "9D4EDD"))
                .padding(.bottom, 10)
            
            Text("Cat Sounds")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            
            Text("\(sounds.count) realistic cat vocalizations")
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
    }
}

struct FelineSoundboardView_Previews: PreviewProvider {
    static var previews: some View {
        FelineSoundboardView()
    }
}
