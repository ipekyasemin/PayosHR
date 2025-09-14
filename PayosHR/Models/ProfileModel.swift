//
//  UserModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation

struct UserProfileModel: Identifiable, Codable {
    let id: UUID                  // Her kullanıcı için benzersiz ID
    let firstName: String         // Ad
    let lastName: String          // Soyad
    let department: String        // Departman
    let title: String             // Ünvan
    let startDate: Date           // Başlama tarihi
    let birthDate: Date           // Doğum tarihi
}
