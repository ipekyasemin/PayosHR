//
//  SettingsModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation

struct SettingItem: Identifiable {
    let id = UUID()
    let title: String       // Örn: "Bildirimler"
    let iconName: String    // Örn: "bell.fill"
    let type: SettingType
}

enum SettingType {
    case navigation  // Başka sayfaya gider (Profil gibi)
    case toggle      // Aç/Kapa (Bildirimler gibi)
    case action      // Harekete geçirir (Çıkış Yap gibi)
}
