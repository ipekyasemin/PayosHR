//
//  SettingsViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation
import Combine
import SwiftUI

class SettingsViewModel: ObservableObject {
    @Published var settings: [SettingItem] = []
    
    // Toggle değişkenleri
    @Published var notificationsEnabled: Bool = false {
        didSet { updateNotifications() }
    }
    @Published var darkModeEnabled: Bool = false {
        didSet { updateTheme() }
    }
    
    @Published var errorMessage: String = ""
    
    init() {
        loadSettings()
        loadPreferences()
    }
    
    func loadSettings() {
        settings = [
            SettingItem(title: "Profil", iconName: "person.crop.circle", type: .navigation),
            SettingItem(title: "Bildirimler", iconName: "bell.fill", type: .toggle),
            SettingItem(title: "Tema (Koyu/Açık)", iconName: "moon.fill", type: .toggle),
            SettingItem(title: "Çıkış Yap", iconName: "arrow.backward.square", type: .action)
        ]
    }
    
    // Lokal veya backend’den ayarları yükle
    func loadPreferences() {
        notificationsEnabled = UserDefaults.standard.bool(forKey: "notificationsEnabled")
        darkModeEnabled = UserDefaults.standard.bool(forKey: "darkModeEnabled")
    }
    
    // Toggle değişince çağrılır
    private func updateNotifications() {
        UserDefaults.standard.set(notificationsEnabled, forKey: "notificationsEnabled")
        // Backend çağrısı yapılabilir
    }
    
    private func updateTheme() {
        UserDefaults.standard.set(darkModeEnabled, forKey: "darkModeEnabled")
        
        // iOS uygulaması için
        if darkModeEnabled {
            UIApplication.shared.windows.first?.overrideUserInterfaceStyle = .dark
        } else {
            UIApplication.shared.windows.first?.overrideUserInterfaceStyle = .light
        }
        
        // Backend çağrısı ile senkron yapılabilir
    }
    
    func handleAction(for setting: SettingItem) {
        if setting.type == .action, setting.title == "Çıkış Yap" {
            logout()
        }
    }
    
    private func logout() {
        print("Kullanıcı çıkış yaptı.")
        // Token sil, kullanıcıyı login ekranına yönlendir
    }
}
