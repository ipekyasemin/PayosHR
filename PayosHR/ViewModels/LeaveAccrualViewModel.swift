//
//  LeaveAccrualViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 5.09.2025.
//

import Foundation
import SwiftUI
import Combine

class LeaveAccrualViewModel: ObservableObject {
    
    @Published var accruals: [LeaveAccrualModel] = []
    @Published var errorMessage: String = "" // Hata mesajı için
    
    init() {
        fetchAccruals()
    }
    
    func fetchAccruals() {
        do {
            // Örnek izin türleri
            let leaveTypes = ["Yıllık İzin", "Raporlu İzin", "Doğum İzni"]
            let year = 2024
            let totalDaysPerYear = 14 // Her yıl için 14 gün
            
            // Her izin türü için örnek hakediş oluştur
            accruals = leaveTypes.map { type in
                let usedDays = Int.random(in: 0...14) // Örnek: rastgele kullanılmış gün
                
                return LeaveAccrualModel(
                    id: UUID(),
                    leaveType: type,
                    startYear: year,
                    endYear: year,
                    totalDays: totalDaysPerYear,
                    usedDays: usedDays
                )
            }
        } catch {
            // Hata olursa mesajı yayınla
            errorMessage = "Hakedişler yüklenirken bir hata oluştu."
        }
    }
}
