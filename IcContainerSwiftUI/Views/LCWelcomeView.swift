//
//  LCWelcomeView.swift
//  IcContainer
//
//  Красивое окно с предложением подписаться на Telegram-канал.
//

import SwiftUI

struct LCWelcomeView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.openURL) private var openURL
    @State private var appear = false

    static let channelURL = URL(string: "https://t.me/icecreamios")!
    static let subscribedKey = "IcContainerSubscribed"

    private let gradient = LinearGradient(
        colors: [Color(red: 0.30, green: 0.90, blue: 0.50), Color(red: 0.05, green: 0.60, blue: 0.40)],
        startPoint: .topLeading, endPoint: .bottomTrailing)

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.03, green: 0.10, blue: 0.08), Color(red: 0.04, green: 0.20, blue: 0.14)],
                startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            Circle().fill(Color.green.opacity(0.25)).frame(width: 280).blur(radius: 90).offset(x: -120, y: -260)
            Circle().fill(Color.mint.opacity(0.30)).frame(width: 300).blur(radius: 100).offset(x: 130, y: 280)

            VStack(spacing: 22) {
                Spacer()

                ZStack {
                    RoundedRectangle(cornerRadius: 34, style: .continuous)
                        .fill(gradient)
                        .frame(width: 116, height: 116)
                        .shadow(color: .green.opacity(0.5), radius: 24, y: 10)
                    Image(systemName: "shippingbox.fill")
                        .font(.system(size: 54, weight: .semibold))
                        .foregroundStyle(.white)
                }
                .scaleEffect(appear ? 1 : 0.6)
                .opacity(appear ? 1 : 0)

                VStack(spacing: 8) {
                    Text("IcContainer")
                        .font(.system(size: 34, weight: .heavy, design: .rounded))
                        .foregroundStyle(.white)
                    Text("Подпишись на наш Telegram-канал, чтобы не пропускать новости, обновления и новые приложения")
                        .font(.system(size: 16, weight: .regular, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.75))
                        .padding(.horizontal, 32)
                }
                .opacity(appear ? 1 : 0)
                .offset(y: appear ? 0 : 20)

                HStack(spacing: 10) {
                    Image(systemName: "paperplane.fill")
                    Text("@icecreamios").fontWeight(.semibold)
                }
                .font(.system(size: 15, design: .rounded))
                .foregroundStyle(.white)
                .padding(.horizontal, 18).padding(.vertical, 10)
                .background(.white.opacity(0.12), in: Capsule())
                .overlay(Capsule().stroke(.white.opacity(0.18), lineWidth: 1))

                Spacer()

                VStack(spacing: 12) {
                    Button {
                        UserDefaults.standard.set(true, forKey: Self.subscribedKey)
                        openURL(Self.channelURL)
                        dismiss()
                    } label: {
                        HStack {
                            Image(systemName: "paperplane.fill")
                            Text("Подписаться")
                        }
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 16)
                        .background(gradient, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                        .shadow(color: .green.opacity(0.45), radius: 14, y: 6)
                    }

                    Button {
                        dismiss()
                    } label: {
                        Text("Позже")
                            .font(.system(size: 16, weight: .medium, design: .rounded))
                            .foregroundStyle(.white.opacity(0.6))
                            .padding(.vertical, 8)
                    }
                }
                .padding(.horizontal, 28)
                .padding(.bottom, 24)
                .opacity(appear ? 1 : 0)
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            withAnimation(.spring(response: 0.7, dampingFraction: 0.75)) { appear = true }
        }
    }
}
