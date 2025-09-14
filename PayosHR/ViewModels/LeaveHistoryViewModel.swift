//
//  LeaveHistoryViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//
import Foundation
import SwiftUI
import Combine

class LeaveHistoryViewModel: ObservableObject {
    @Published var leaveHistory: [LeaveHistoryModel] = [] // Kullanıcının göreceği geçmiş izin kayıtları
    @Published var errorMessage: String = "" // Hata mesajı varsa burada tutulacak
    
    init() {
        // ViewModel ilk çalıştığında izin geçmişini yükle
        fetchLeaveHistory()
    }
    
    // Geçmiş izinleri fetch eden fonksiyon
    func fetchLeaveHistory() {
        // Şimdilik dummy veri ekliyoruz
        leaveHistory = [
            LeaveHistoryModel(
                id: UUID(),
                leaveType: "Yıllık İzin",
                startDate: Date(timeIntervalSinceNow: -86400 * 10),
                endDate: Date(timeIntervalSinceNow: -86400 * 5),
                status: "Onaylandı"
            ),
            LeaveHistoryModel(
                id: UUID(),
                leaveType: "Raporlu İzin",
                startDate: Date(timeIntervalSinceNow: -86400 * 20),
                endDate: Date(timeIntervalSinceNow: -86400 * 18),
                status: "Beklemede"
            ),
            LeaveHistoryModel(
                id: UUID(),
                leaveType: "Ücretsiz İzin",
                startDate: Date(timeIntervalSinceNow: -86400 * 40),
                endDate: Date(timeIntervalSinceNow: -86400 * 35),
                status: "Reddedildi"
            )
        ]
    }
}



//Backend API’den veri çekmek için fetch fonksiyonunu kullanacağız.
//Örnek: URLSession veya Alamofire ile GET isteği atacağız.
//Gelen veriyi ViewModel’deki @Published değişkene atayacağız.
//Böylece SwiftUI View otomatik olarak güncellenecek.
//UI değişmeyecek, sadece veriler artık gerçek backend’den gelecek.

