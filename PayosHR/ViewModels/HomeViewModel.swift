//
//  HomeViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation
import SwiftUI

class HomeViewModel: ObservableObject { //ObservableObject demek: Bu sınıfın içindeki @Published değişkenler değiştiğinde, ona bağlı View’ler otomatik güncellenir.
    
    @Published var homeData: HomeModel //Ana sayfada gösterilecek veri (tarih, duyurular, hızlı işlemler
    @Published var userName: String = ""
    
    init() {
        // Başlangıçta dummy veri
        self.homeData = HomeModel(
            headerDate: Date(),
            announcements: [
                HomeModel.Announcement(
                    title: "Toplantı",
                    description: "Saat 14:00'te proje toplantısı",
                    date: Date()
                ),
                HomeModel.Announcement(
                    title: "Doğum Günü 🎂",
                    description: "Ayşe Hanım’ın doğum günü",
                    date: Date()
                )
            ],
            quickActions: [
                HomeModel.QuickAction(
                    title: "İzin Talebi",
                    iconName: "calendar.badge.plus",
                    color: .blue
                ),
                HomeModel.QuickAction(
                    title: "İzin Geçmişi",
                    iconName: "clock.arrow.circlepath",
                    color: .green
                ),
                HomeModel.QuickAction(
                    title: "Hakedişler",
                    iconName: "star.fill",
                    color: .yellow
                )
            ]
        )
    }
    
    
    // Tarihi formatlı string olarak döndürür
    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy, EEEE"
        formatter.locale = Locale(identifier: "tr_TR")
        return formatter.string(from: homeData.headerDate)
    }
    
    // Kullanıcı adını günceller
    func updateUserName(_ name: String) {
        self.userName = name
    }
    
    //Yeni duyuru eklemek için
    func addAnnouncement(title: String, description: String?) {
        let newAnnouncement = HomeModel.Announcement(
            title: title,
            description: description,
            date: Date()
        )
        homeData.announcements.append(newAnnouncement)//Bu satır ile announcements dizisine yeni bir duyuru ekliyoruz.
    }
    
    //Yeni hızlı işlem eklemek için
    func addQuickAction(title: String, iconName: String, color: Color) {
        let newAction = HomeModel.QuickAction(
            title: title,
            iconName: iconName,
            color: color
        )
        homeData.quickActions.append(newAction) //bu satırda yeni hızlı işlem kartını listeye ekliyoruz.
    }
}

//HomeViewModel → HomeView’e veri sağlar
//homeData → ana sayfa verisi (model)
//userName → kullanıcı adı
//Fonksiyonlar→ veri ekleme, kullanıcı adı güncelleme ve tarih formatlama
