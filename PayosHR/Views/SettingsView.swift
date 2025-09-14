//
//  SettingsView.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import SwiftUI

struct SettingsView: View {
    @StateObject private var viewModel = SettingsViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.3) // Arka plan
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 15) {
                      
                        ForEach(viewModel.settings) { setting in
                            switch setting.type {
                            case .toggle:
                                ToggleRow(title: setting.title, iconName: setting.iconName, isOn: binding(for: setting))
                            case .navigation:
                                NavigationLink(destination: destinationView(for: setting)) {
                                    SettingRow(title: setting.title, iconName: setting.iconName)
                                }
                            case .action:
                                Button(action: {
                                    viewModel.handleAction(for: setting)
                                }) {
                                    SettingRow(title: setting.title, iconName: setting.iconName)
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Ayarlar")
        }
    }
    
    // Toggle için binding
    private func binding(for setting: SettingItem) -> Binding<Bool> {
        switch setting.title {
        case "Bildirimler":
            return $viewModel.notificationsEnabled
        case "Tema (Koyu/Açık)":
            return $viewModel.darkModeEnabled
        default:
            return .constant(false)
        }
    }
    
    // NavigationLink destination
    @ViewBuilder
    private func destinationView(for setting: SettingItem) -> some View {
        switch setting.title {
       // case "Profil":
            //ProfileView()
        case "Uygulama Hakkında":
            Text("Uygulama Hakkında sayfası")
                .padding()
        default:
            EmptyView()
        }
    }
}

// Tek satırlık ayar görünümü
struct SettingRow: View {
    let title: String
    let iconName: String
    
    var body: some View {
        HStack {
            Image(systemName: iconName)
                .foregroundColor(.blue)
                .frame(width: 25)
            Text(title)
                .foregroundColor(.gray)
            Spacer()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}

// Toggle satırı
struct ToggleRow: View {
    let title: String
    let iconName: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Image(systemName: iconName)
                .foregroundColor(.blue)
                .frame(width: 25)
            Text(title)
                .foregroundColor(.gray)
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}

#Preview {
    SettingsView()
}
