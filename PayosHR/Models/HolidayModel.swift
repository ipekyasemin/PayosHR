//
//  HolidayyModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 8.09.2025.
//

import Foundation

// Resmi tatil bilgisini temsil eder
struct HolidayModel: Identifiable, Codable {
    let id: UUID                  // Her tatilin benzersiz ID'si
    let name: String              // Tatilin adı (örn. "Cumhuriyet Bayramı")
    let startDate: Date           // Tatilin başlangıç tarihi
    let endDate: Date             // Tatilin bitiş tarihi
}
