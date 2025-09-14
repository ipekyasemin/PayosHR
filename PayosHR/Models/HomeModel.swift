//
//  HomeModel.swift .swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//
import Foundation
import SwiftUI

// Ana sayfa (Dashboard) modeli
struct HomeModel: Identifiable {
    let id = UUID()   // Her HomeModel nesnesine benzersiz ID verir (Listelerde lazım olur)
    
    var headerDate: Date                 // Ana sayfanın üstünde gösterilecek tarih
    var announcements: [Announcement]    // Duyurular listesi
    var quickActions: [QuickAction]      // Hızlı işlemler listesi
    
    // Duyuru modeli
    struct Announcement: Identifiable {
        var id = UUID()                  // Her duyuru için benzersiz ID
        var title: String                // Duyuru başlığı (örn: "Toplantı")
        var description: String?         // Duyuru açıklaması (opsiyonel olabilir)
        var date: Date                   // Duyurunun tarihi
    }
    
    // Hızlı işlem modeli
    struct QuickAction: Identifiable {
        var id = UUID()                  // Her işlem için benzersiz ID
        var title: String                // İşlem adı (örn: "İzin İşlemleri")
        var iconName: String             // SF Symbol ikonu (örn: "calendar.badge.plus")
        var color: Color                 // İkonun/işlemin rengi
    }
}
