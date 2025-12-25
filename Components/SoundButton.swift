//
//  SoundButton.swift
//  PurrSync
//
//  Reusable button for soundboard with custom cat icons
//

import SwiftUI

struct FelineSoundButton: View {
    let icon: String  // Asset image name (cat1, cat2, etc.)
    let title: String
    let color: Color
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
            FelineAudioController.shared.triggerMediumHaptic()
        }) {
            VStack(spacing: 0) {
                Spacer(minLength: 0)
                // Flat minimalist cat icon with vibrant gradient
                Image(icon)
                    .renderingMode(.template)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 44, height: 44)
                    .overlay(
                        LinearGradient(
                            colors: isActive ? 
                                [.white, .white.opacity(0.8)] : 
                                [color, color.opacity(0.8), color.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .mask(
                            Image(icon)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                        )
                    )
                    .foregroundColor(.clear)
                    .shadow(color: isActive ? color.opacity(0.5) : .clear, radius: 8)
                    .scaleEffect(isActive ? 1.1 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isActive)
                    .padding(.bottom, 8)
                
                // Title
                Text(title)
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundColor(isActive ? .white : .white.opacity(0.85))
                    .lineLimit(1)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 4)
                    .minimumScaleFactor(0.7)
                
                Spacer(minLength: 0)
            }
            .padding(.all, 10)
            .frame(maxWidth: .infinity)
            .aspectRatio(1, contentMode: .fit)
            .background(
                ZStack {
                    // Background
                    RoundedRectangle(cornerRadius: 24)
                        .fill(
                            LinearGradient(
                                colors: isActive ? [
                                    color.opacity(0.3),
                                    color.opacity(0.15)
                                ] : [
                                    Color(hex: "1A1A1A"),
                                    Color(hex: "0F0F0F")
                                ],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                    
                    // Border
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            isActive ? color.opacity(0.7) : Color.white.opacity(0.05),
                            lineWidth: isActive ? 2 : 1
                        )
                }
            )
            .shadow(color: isActive ? color.opacity(0.4) : Color.black.opacity(0.4), radius: 10, x: 0, y: 5)
        }
        .buttonStyle(CatSoundButtonStyle())
    }
}

struct CatSoundButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.92 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

struct SoundButton_Previews: PreviewProvider {
    static var previews: some View {
        ZStack {
            Color(hex: "121212")
                .ignoresSafeArea()
            
            HStack(spacing: 20) {
                FelineSoundButton(
                    icon: "cat1",
                    title: "Purr",
                    color: Color(hex: "9D4EDD"),
                    isActive: false,
                    action: {}
                )
                .frame(width: 120, height: 120)
                
                FelineSoundButton(
                    icon: "cat3",
                    title: "Hiss",
                    color: Color(hex: "FF0080"),
                    isActive: true,
                    action: {}
                )
                .frame(width: 120, height: 120)
            }
            .padding()
        }
        .preferredColorScheme(.dark)
    }
}
