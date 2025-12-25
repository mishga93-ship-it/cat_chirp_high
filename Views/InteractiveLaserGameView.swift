//
//  LaserGameView.swift
//  PurrSync
//
//  Interactive game for cats with Laser, Mouse, and Butterfly modes
//

import SwiftUI

enum GameMode: String, CaseIterable {
    case laser = "Laser"
    case mouse = "Mouse"
    case butterfly = "Butterfly"
    case fish = "Fish"
    
    var icon: String {
        switch self {
        case .laser: return "laser.burst"
        case .mouse: return "circle.fill" // We'll style this or use a custom view
        case .butterfly: return "butterfly"
        case .fish: return "fish.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .laser: return .red
        case .mouse: return Color(hex: "A8A8A8")
        case .butterfly: return .orange
        case .fish: return .blue
        }
    }
}

struct InteractiveLaserGameView: View {
    @Binding var hideTabBar: Bool
    @State private var position: CGPoint = CGPoint(x: 200, y: 400)
    @State private var isPlaying = false
    @State private var selectedMode: GameMode = .laser
    @State private var moveTimer: Timer?
    @State private var rotation: Double = 0
    @State private var flapWings = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Dark background
                Color.black.ignoresSafeArea()
                
                if !isPlaying {
                    // Menu
                    VStack(spacing: 40) {
                        Text("Game for Cats")
                            .font(.system(size: 40, weight: .black, design: .rounded))
                        .foregroundColor(.white)
                            .padding(.top, 60)
                        
                        VStack(spacing: 20) {
                            ForEach(GameMode.allCases, id: \.self) { mode in
                                Button(action: {
                                    selectedMode = mode
                                    startGame(in: geometry.size)
                                }) {
                                    HStack(spacing: 20) {
                                        if mode == .butterfly {
                                            // Custom Butterfly Icon for Menu
                                            ZStack {
                                                HStack(spacing: -2) {
                                                    Ellipse().fill(mode.color).frame(width: 15, height: 10).rotationEffect(.degrees(-20))
                                                    Ellipse().fill(mode.color).frame(width: 15, height: 10).rotationEffect(.degrees(20))
                                                }
                                                Capsule().fill(Color.black).frame(width: 3, height: 15)
                                            }
                                            .frame(width: 50)
                                        } else if mode == .mouse {
                                            // Custom Mouse Icon for Menu
        ZStack {
                                                Ellipse()
                                                    .fill(mode.color)
                                                    .frame(width: 30, height: 20)
                                                Circle()
                                                    .fill(mode.color)
                                                    .frame(width: 10)
                                                    .offset(x: -12, y: -8)
                                                Circle()
                                                    .fill(mode.color)
                                                    .frame(width: 10)
                                                    .offset(x: -12, y: 8)
                                            }
                                            .frame(width: 50)
                                        } else {
                                            Image(systemName: mode.icon)
                                                .font(.system(size: 30))
                                                .foregroundColor(mode.color)
                                                .frame(width: 50)
                                        }
                                        
                                        Text(mode.rawValue)
                                            .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                
                Spacer()
                
                                        Image(systemName: "play.fill")
                                            .foregroundColor(.white.opacity(0.3))
                                    }
                                    .padding(.horizontal, 30)
                                    .padding(.vertical, 20)
                    .background(
                                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.white.opacity(0.1))
                            .overlay(
                                                RoundedRectangle(cornerRadius: 20)
                                                    .stroke(mode == selectedMode ? mode.color : Color.white.opacity(0.1), lineWidth: 2)
                            )
                    )
                }
                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(.horizontal, 30)
                        
                        Spacer()
                        
                        Text("Select a mode and let your cat play!")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundColor(.white.opacity(0.5))
                            .padding(.bottom, 120)
                    }
                } else {
                    // Game
                    ZStack {
                        // Moving object
                        movingObject
                            .position(position)
                            .rotationEffect(.degrees(rotation))
                            .animation(.easeInOut(duration: 0.8), value: position)
                            .onTapGesture {
                                FelineAudioController.shared.triggerSuccessHaptic()
                            }
                        
                        // Exit button
                        VStack {
                            HStack {
                    Button(action: {
                                    stopGame()
                                }) {
                                    Image(systemName: "xmark.circle.fill")
                                        .font(.system(size: 44))
                                        .foregroundColor(.white.opacity(0.3))
                                        .padding(30)
                    }
                    .buttonStyle(PlainButtonStyle())
                    
                                Spacer()
                            }
                            Spacer()
                        }
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
        .onDisappear {
            stopGame()
        }
    }
    
    private var movingObject: some View {
        Group {
            switch selectedMode {
            case .laser:
                ZStack {
                    Circle()
                        .fill(Color.red.opacity(0.3))
                        .frame(width: 40, height: 40)
                        .blur(radius: 5)
                    
                    Circle()
                        .fill(Color.red)
                        .frame(width: 25, height: 25)
                        .shadow(color: .red, radius: 15)
                    
                    Circle()
                        .fill(Color.white)
                        .frame(width: 10, height: 10)
                }
            case .mouse:
                ZStack {
                    // Mouse Tail (At the bottom)
                    Capsule()
                        .fill(Color(hex: "888888"))
                        .frame(width: 4, height: 20)
                        .offset(y: 25) // Connected to bottom of body
                    
                    // Mouse Body
                    Ellipse()
                        .fill(Color(hex: "A8A8A8"))
                        .frame(width: 35, height: 50)
                    
                    // Mouse Head (At the top)
                    ZStack {
                        // Ears
                        Circle().fill(Color(hex: "FFC0CB")).frame(width: 16).offset(x: -12, y: -15)
                        Circle().fill(Color(hex: "FFC0CB")).frame(width: 16).offset(x: 12, y: -15)
                        
                        // Eyes
                        Circle().fill(Color.black).frame(width: 4).offset(x: -6, y: -5)
                        Circle().fill(Color.black).frame(width: 4).offset(x: 6, y: -5)
                        
                        // Nose
                        Circle().fill(Color.pink).frame(width: 6).offset(y: -22)
                    }
                    .offset(y: -10)
                }
                .frame(width: 40, height: 80)
            case .butterfly:
                ZStack {
                    // Wings construction using Ellipses
                    HStack(spacing: -10) {
                        // Left wings
                        VStack(spacing: -15) {
                            Ellipse()
                                .fill(Color.orange)
                                .frame(width: 35, height: 25)
                                .rotationEffect(.degrees(-20))
                            Ellipse()
                                .fill(Color.orange.opacity(0.8))
                                .frame(width: 25, height: 20)
                                .rotationEffect(.degrees(20))
                        }
                        .scaleEffect(x: flapWings ? 0.2 : 1.0, anchor: .trailing)
                        
                        // Right wings
                        VStack(spacing: -15) {
                            Ellipse()
                                .fill(Color.orange)
                                .frame(width: 35, height: 25)
                                .rotationEffect(.degrees(20))
                            Ellipse()
                                .fill(Color.orange.opacity(0.8))
                                .frame(width: 25, height: 20)
                                .rotationEffect(.degrees(-20))
                        }
                        .scaleEffect(x: flapWings ? 0.2 : 1.0, anchor: .leading)
                    }
                    
                    // Body
                    Capsule()
                        .fill(Color.black)
                        .frame(width: 6, height: 35)
                        .shadow(color: .orange.opacity(0.5), radius: 5)
                }
                .onAppear {
                    withAnimation(.easeInOut(duration: 0.15).repeatForever(autoreverses: true)) {
                        flapWings = true
                    }
                }
            case .fish:
                ZStack {
                    // Tail (Connected behind the body)
                    Path { path in
                        path.move(to: CGPoint(x: 20, y: 17.5))
                        path.addLine(to: CGPoint(x: 0, y: 5))
                        path.addLine(to: CGPoint(x: 0, y: 30))
                        path.closeSubpath()
                    }
                    .fill(Color.blue.opacity(0.8))
                    .frame(width: 20, height: 35)
                    .offset(x: -38) // Perfectly joined to the 60px body
                    
                    // Fish Body
                    Ellipse()
                        .fill(Color.blue)
                        .frame(width: 60, height: 35)
                        .overlay(
                            ZStack {
                                // Eye
                                Circle()
                                    .fill(Color.white)
                                    .frame(width: 10)
                                    .overlay(Circle().fill(Color.black).frame(width: 5))
                                    .offset(x: 18, y: -6)
                                
                                // Gills/Scales
                                HStack(spacing: 4) {
                                    Capsule().fill(Color.white.opacity(0.2)).frame(width: 2, height: 12)
                                    Capsule().fill(Color.white.opacity(0.2)).frame(width: 2, height: 16)
                                    Capsule().fill(Color.white.opacity(0.2)).frame(width: 2, height: 12)
                                }
                                .offset(x: -5)
                            }
                        )
                    
                    // Top Fin
                    Ellipse()
                        .fill(Color.blue.opacity(0.7))
                        .frame(width: 20, height: 12)
                        .offset(y: -18)
                }
                .shadow(color: .blue.opacity(0.4), radius: 8)
            }
        }
    }
    
    private func startGame(in size: CGSize) {
        isPlaying = true
        hideTabBar = true
        moveTimer = Timer.scheduledTimer(withTimeInterval: 0.9, repeats: true) { _ in
            moveObject(in: size)
        }
    }
    
    private func stopGame() {
        moveTimer?.invalidate()
        moveTimer = nil
        isPlaying = false
        hideTabBar = false
    }
    
    private func moveObject(in size: CGSize) {
        let padding: CGFloat = 60
        let newX = CGFloat.random(in: padding...(size.width - padding))
        let newY = CGFloat.random(in: padding...(size.height - padding))
        
        // Calculate rotation for mouse/butterfly to point towards movement
        let diffX = newX - position.x
        let diffY = newY - position.y
        let angle = atan2(diffY, diffX) * 180 / .pi
        
        withAnimation(.easeInOut(duration: 0.8)) {
            position = CGPoint(x: newX, y: newY)
            rotation = angle + 90
        }
        
        FelineAudioController.shared.triggerLightHaptic()
    }
}

struct InteractiveLaserGameView_Previews: PreviewProvider {
    static var previews: some View {
        InteractiveLaserGameView(hideTabBar: .constant(false))
    }
}
