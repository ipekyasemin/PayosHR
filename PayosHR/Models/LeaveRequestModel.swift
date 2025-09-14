//
//  LeaveRequestModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//

import Foundation
struct LeaveRequestModel: Identifiable, Codable {//Codable → Backend ile JSON formatında veri alışverişi yapmak için. (Gönderirken encode, alırken decode).
    
    let id: UUID = UUID()          // Her talep için benzersiz ID,UUID() otomatik olarak benzersiz bir kimlik üretir.
    var leaveType: String          // İzin türü (Yıllık, Raporlu vb.)
    var startDate: Date            // Başlangıç tarihi
    var endDate: Date              // Bitiş tarihi
    var workingDays: Int           // İş günü sayısı
    var location: String           // Konum / departman
    var description: String?       // Açıklama (opsiyonel)
    var status: String = "Beklemede" // Talebin durumu (Onaylandı, Beklemede, Reddedildi)
}
//Identifiable → SwiftUI listeleri (List, ForEach) kolayca gösterebilsin diye.
