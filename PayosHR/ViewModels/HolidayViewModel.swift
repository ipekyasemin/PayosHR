//
//  HolidayViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 8.09.2025.
//

import Foundation
import Combine

class HolidayViewModel: ObservableObject {
    @Published var holidays: [HolidayModel] = []    // Gösterilecek tatil listesi
    @Published var errorMessage: String = ""       // Hata mesajı
    
    init() {
        fetchHolidays()
    }
    
    // Geçici olarak dummy veri yükleniyor, ileride API’den çekilecek
    func fetchHolidays() {
        // Dummy veri
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        
        holidays = [
            HolidayModel(id: UUID(), name: "Yılbaşı", startDate: formatter.date(from: "2025-01-01")!, endDate: formatter.date(from: "2025-01-01")!),
            HolidayModel(id: UUID(), name: "23 Nisan Ulusal Egemenlik ve Çocuk Bayramı", startDate: formatter.date(from: "2025-04-23")!, endDate: formatter.date(from: "2025-04-23")!),
            HolidayModel(id: UUID(), name: "Ramazan Bayramı", startDate: formatter.date(from: "2025-04-12")!, endDate: formatter.date(from: "2025-04-14")!)
        ]
    }
}
