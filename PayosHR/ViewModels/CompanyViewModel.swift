//
//  CompanyViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import Foundation

class CompanyViewModel: ObservableObject {
    @Published var company: CompanyModel?      // Şirket bilgilerini tutar
    @Published var errorMessage: String = ""  // Hata durumunda mesaj
    
    init() {
        fetchCompany()
    }
    
    func fetchCompany() {
        // Dummy (örnek) veriler - Payosfer için
        let dummyCompany = CompanyModel(
            id: UUID(),
            logoURL: "https://via.placeholder.com/150", // Gerçek logo linki eklenebilir
            name: "Payosfer Teknoloji A.Ş.",
            taxOffice: "İstanbul,Ataşehir",
            taxNumber: "9876543210",
            address: "Levent Mah. Büyükdere Cad. No: 250 Beşiktaş / İstanbul",
            phone: "+90 212 444 77 88",
            email: "info@payosfer.com"
        )
        
        // Başarıyla veri çekilmiş gibi atama yapıyoruz
        self.company = dummyCompany
    }
}
