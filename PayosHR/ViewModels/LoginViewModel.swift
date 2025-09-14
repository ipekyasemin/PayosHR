//
//  LoginViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 9.09.2025.
//
import Foundation
import SwiftUI
import Combine

class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String? = nil
    
    //  Email doğrulama fonksiyonu
    private func isValidEmail(_ email: String) -> Bool {
        // Basit regex kontrolü
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}"
        let predicate = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return predicate.evaluate(with: email)
    }
    
    // Login fonksiyonu
    func login() {
        // Boş alan kontrolü
        guard !email.isEmpty else {
            errorMessage = "E-mail alanı boş bırakılamaz"
            isLoggedIn = false
            return
        }
        
        guard !password.isEmpty else {
            errorMessage = "Şifre alanı boş bırakılamaz"
            isLoggedIn = false
            return
        }
        
        // Email formatı kontrolü
        guard isValidEmail(email) else {
            errorMessage = "Geçerli bir e-mail giriniz"
            isLoggedIn = false
            return
        }
        
        // Şimdilik placeholder login
        errorMessage = nil
        isLoggedIn = true
        print("login() çağrıldı: Email ve şifre kontrol edildi, backend gelince API eklenecek")
    }
}
