//
//  HomeView.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var tokenPrefix: String = "yok" // Keychain özeti

    var body: some View {
        ZStack {
            Color.gray.opacity(0.3).ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // Kullanıcı Kutucuğu + Tarih (+ sağda Token rozeti)
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("İyi günler, \(viewModel.userName) 👋")
                                .font(.title2).bold().foregroundColor(.white)
                            Text(viewModel.formattedDate())
                                .font(.subheadline).foregroundColor(.white.opacity(0.8))
                        }
                        Spacer()
                        TokenBadgeView(prefix: tokenPrefix) // ← eklendi
                    }
                    .padding()
                    .frame(height: 130)
                    .background(
                        LinearGradient(colors: [Color.blue, Color.blue.opacity(0.3)],
                                       startPoint: .topLeading, endPoint: .bottomTrailing)
                    )
                    .cornerRadius(16)
                    .padding(.horizontal)

                    // BUGÜN Kutucuğu + Duyurular
                    VStack(alignment: .leading, spacing: 12) {
                        Text("BUGÜN 📅 ").font(.title3).bold()

                        ForEach(viewModel.homeData.announcements) { announcement in
                            VStack(alignment: .leading, spacing: 4) {
                                Text(announcement.title).font(.headline)
                                if let desc = announcement.description {
                                    Text(desc).font(.subheadline).foregroundColor(.gray)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding()

                    // HIZLI İŞLEMLER Başlığı
                    Text("HIZLI İŞLEMLER ⚡️").font(.title3).bold().padding(.horizontal)

                    // Hızlı İşlemler Kartları
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(viewModel.homeData.quickActions) { action in
                                NavigationLink(destination: destinationView(for: action.title)) {
                                    VStack {
                                        Image(systemName: action.iconName)
                                            .font(.largeTitle)
                                            .foregroundColor(action.color)
                                        Text(action.title)
                                            .font(.caption)
                                            .multilineTextAlignment(.center)
                                    }
                                    .frame(width: 110, height: 100)
                                    .background(Color.white)
                                    .cornerRadius(16)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .padding(.vertical)
            }
        }
        .onAppear {
            viewModel.updateUserName("Yasemin")
            if let t = try? KeychainService().readToken() {
                tokenPrefix = String(t.prefix(20))
            } else {
                tokenPrefix = "yok"
            }
        }
    }

    // MARK: - Hızlı İşlemler için NavigationLink hedefi
    @ViewBuilder
    func destinationView(for title: String) -> some View {
        switch title {
        case "İzin Talebi":   LeaveRequestView()
        case "İzin Geçmişi":  LeaveHistoryView()
        case "Hakedişler":    LeaveAccrualView()
        default:              Text("Sayfa bulunamadı")
        }
    }
}

// Küçük token rozeti bileşeni (çakışma olmasın diye private)
private struct TokenBadgeView: View {
    let prefix: String
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "key.fill")
            Text(prefix == "yok" ? "Token yok" : "Token: \(prefix)")
        }
        .font(.footnote)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
    }
}

struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack { HomeView() }
    }
}
