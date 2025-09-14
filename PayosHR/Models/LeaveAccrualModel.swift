//
//  LeaveAccrualModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 5.09.2025.
//

import Foundation

struct LeaveAccrualModel: Identifiable, Codable {
    let id: UUID
    let leaveType: String        // İzin türü (Yıllık İzin, Raporlu İzin vb.)
    let startYear: Int           // Başlangıç yılı
    let endYear: Int             // Bitiş yılı
    let totalDays: Int           // Hak edilen toplam gün sayısı
    let usedDays: Int            // Kullanılan izin gün sayısı
    
    var remainingDays: Int {     // Kalan izin
        totalDays - usedDays
    }
}
