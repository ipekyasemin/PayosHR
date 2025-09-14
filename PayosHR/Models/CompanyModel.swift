//
//  CompanyModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation

struct CompanyModel: Identifiable, Codable {
    let id: UUID
    let logoURL: String   // Logo için URL (örneğin backendden link gelecek)
    let name: String      // Firma Adı
    let taxOffice: String // Vergi Dairesi
    let taxNumber: String // Vergi No
    let address: String   // Adres
    let phone: String     // Telefon
    let email: String     // Email
}
