//
//  SettingsView.swift
//  PurrSync
//
//  App settings and preferences
//

import SwiftUI

struct AppSettingsView: View {
    @AppStorage("hapticsEnabled") private var hapticsEnabled = true
    @AppStorage("darkModeEnabled") private var darkModeEnabled = true
    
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
                    
                    // Settings sections
                    VStack(spacing: 20) {
                        // Preferences section
                        preferencesSection
                        
                        // About section
                        aboutSection
                    }
                    .padding(.horizontal, 30)
                    
                    Spacer(minLength: 120) // Space for tab bar
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    // MARK: - Header
    
    private var header: some View {
        VStack(spacing: 8) {
            Image(systemName: "gearshape.circle.fill")
                .font(.system(size: 50))
                .foregroundColor(Color(hex: "5A189A"))
                .shadow(color: Color(hex: "5A189A").opacity(0.5), radius: 20)
            
            Text("Settings")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundColor(.white)
            
            Text("Customize your experience")
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
    }
    
    // MARK: - Preferences Section
    
    private var preferencesSection: some View {
        VStack(spacing: 0) {
            // Section header
            HStack {
                Text("Preferences")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(Color(hex: "1A1A1A"))
            
            // Haptic feedback toggle
            settingRow(
                icon: "hand.tap.fill",
                iconColor: Color(hex: "FF0080"),
                title: "Haptic Feedback",
                description: "Feel vibrations on interactions",
                toggle: $hapticsEnabled
            )
            
            Divider()
                .background(Color.white.opacity(0.1))
                .padding(.horizontal, 20)
            
            // Dark mode toggle (locked to on)
            settingRow(
                icon: "moon.fill",
                iconColor: Color(hex: "9D4EDD"),
                title: "Dark Mode",
                description: "Always enabled for comfort",
                toggle: $darkModeEnabled,
                isLocked: true
            )
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(hex: "0F0F0F"))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
        )
    }
    
    // MARK: - About Section
    
    private var aboutSection: some View {
        VStack(spacing: 0) {
            // Section header
            HStack {
                Text("About")
                    .font(.system(size: 18, weight: .bold, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                Spacer()
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .background(Color(hex: "1A1A1A"))
            
            // App info
            VStack(spacing: 16) {
                // Version
                infoRow(icon: "info.circle.fill", iconColor: Color(hex: "00D4FF"), title: "Version", value: "1.0")
                
                Divider()
                    .background(Color.white.opacity(0.1))
                    .padding(.horizontal, 20)
                
                // Developer
                infoRow(icon: "person.circle.fill", iconColor: Color(hex: "FFD700"), title: "Developer", value: "PurrSync Team")
                
                Divider()
                    .background(Color.white.opacity(0.1))
                    .padding(.horizontal, 20)
                
                // Description
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Image(systemName: "sparkles")
                            .font(.system(size: 20))
                            .foregroundColor(Color(hex: "E0AAFF"))
                            .frame(width: 30)
                        
                        Text("Description")
                            .font(.system(size: 16, weight: .semibold, design: .rounded))
                            .foregroundColor(.white.opacity(0.9))
                        
                        Spacer()
                    }
                    
                    Text("PurrSync is a neural cat translator with soundboard, training tools, and interactive games.")
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundColor(.white.opacity(0.6))
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.leading, 30)
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 12)
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(hex: "0F0F0F"))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.white.opacity(0.05), lineWidth: 1)
                )
        )
    }
    
    // MARK: - Helper Views
    
    private func settingRow(
        icon: String,
        iconColor: Color,
        title: String,
        description: String,
        toggle: Binding<Bool>,
        isLocked: Bool = false
    ) -> some View {
        HStack(spacing: 16) {
            // Icon
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(iconColor)
                .frame(width: 30)
            
            // Text
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundColor(.white.opacity(0.9))
                
                Text(description)
                    .font(.system(size: 13, weight: .medium, design: .rounded))
                    .foregroundColor(.white.opacity(0.5))
            }
            
            Spacer()
            
            // Toggle
            Toggle("", isOn: toggle)
                .labelsHidden()
                .tint(iconColor)
                .disabled(isLocked)
                .onChange(of: toggle.wrappedValue) { _ in
                    if hapticsEnabled && !isLocked {
                        FelineAudioController.shared.triggerLightHaptic()
                    }
                }
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 16)
    }
    
    private func infoRow(icon: String, iconColor: Color, title: String, value: String) -> some View {
        HStack(spacing: 16) {
            // Icon
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(iconColor)
                .frame(width: 30)
            
            // Title
            Text(title)
                .font(.system(size: 16, weight: .semibold, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
            
            Spacer()
            
            // Value
            Text(value)
                .font(.system(size: 16, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding(.horizontal, 20)
        .padding(.vertical, 12)
    }
}

struct AppSettingsView_Previews: PreviewProvider {
    static var previews: some View {
        AppSettingsView()
    }
}

