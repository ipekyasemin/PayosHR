//
//  LeaveRequestViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//

// Bu ViewModel, kullanıcıdan gelen form verilerini tutacak, doğrulama yapacak ve backend’e göndermeye hazır hale getirecek.

import Foundation
import SwiftUI
import Combine

class LeaveRequestViewModel: ObservableObject { //ObservableObject, SwiftUI’de View ile veri bağlantısı kurmak için kullanılır.
    // Form alanları
    let leaveTypes = ["Yıllık İzin", "Mazeret İzni", "Doğum İzni", "Babalık İzni", "Evlilik İzni", "Ölüm İzni", "Diğer"]
 

    init() {
        self.leaveType = leaveTypes.first ?? ""
    }

    @Published var leaveType: String = ""
    
    @Published var startDate: Date = Date() {
        didSet { updateWorkingDays() } // Tarih değişince iş gününü güncelle
    }
    
    @Published var endDate: Date = Date() {
        didSet { updateWorkingDays() } // Tarih değişince iş gününü güncelle
    }
    
    @Published var workingDays: Int = 1
    @Published var location: String = ""
    @Published var description: String = ""
    @Published var leaveRequest: LeaveRequestModel? = nil// API’den gelen veya gönderilecek talep,Bu değişken, oluşturulan izin talebini model formatında saklar.Backend’e gönderilecek veri veya View’da gösterilecek veri burada tutulur.
    @Published var errorMessage: String = ""//Hata mesajı
    
    // Form doğrulama
    func validateForm() -> Bool {
        if leaveType.isEmpty {
            errorMessage = "İzin türü seçilmelidir."
            return false
        }
        if startDate > endDate {
            errorMessage = "Başlangıç tarihi bitiş tarihinden sonra olamaz."
            return false
        }
        if location.isEmpty {
            errorMessage = "Konum alanı boş olamaz."
            return false
        }
        return true
    }
    
    // Yeni izin talebi oluştur
    func createLeaveRequest() {
        guard validateForm() else { return }  //Önce formun doğru doldurulup doldurulmadığını kontrol ediyoruz.
        
        let newRequest = LeaveRequestModel(
            leaveType: leaveType,
            startDate: startDate,
            endDate: endDate,
            workingDays: workingDays, // Güncel iş günü sayısı
            location: location,
            description: description,
            status: "Beklemede"
        )
        
        leaveRequest = newRequest // Form verisini ViewModel içinde saklıyoruz
        
        // Burada backend API çağrısı yapılacak
        // örnek: submitToBackend(request: newRequest)
    }
    
    // Örnek API çağrısı (daha sonra backend’e bağlanacak)
    func submitToBackend(request: LeaveRequestModel) {
        // URLSession veya Alamofire ile POST isteği
        // response ile leaveRequest güncellenebilir
    }
    
    // İş Günü Hesaplama
    private func calculateWorkingDays(from start: Date, to end: Date) -> Int {
        let calendar = Calendar.current
        var count = 0
        var currentDate = start
        
        while currentDate <= end {
            let weekday = calendar.component(.weekday, from: currentDate)
            if weekday != 1 && weekday != 7 { // Cumartesi ve Pazar hariç
                count += 1
            }
            guard let nextDate = calendar.date(byAdding: .day, value: 1, to: currentDate) else { break }
            currentDate = nextDate
        }
        return count
    }
    
    private func updateWorkingDays() {
        workingDays = calculateWorkingDays(from: startDate, to: endDate)
    }
}

//Form alanları → Kullanıcının girdiği verileri tutar.
//validateForm() → Formun doğru doldurulup doldurulmadığını kontrol eder.
//createLeaveRequest() → Formdan model oluşturur ve leaveRequest değişkenine atar.
//submitToBackend() → Backend ile iletişim fonksiyonu (henüz boş).
//@Published değişkenler → View ile otomatik bağlantı sağlar.
