//
//  LoginModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 9.09.2025.
import Foundation

// Kullanıcıdan backend'e gönderilecek login bilgileri
struct LoginRequest: Codable {
    let email: String       // Kullanıcının girdiği e-mail
    let password: String    // Kullanıcının girdiği şifre
}

// Backend'den dönecek cevap
struct LoginResponse: Codable {
    let userName: String    // Kullanıcının adı
    let token: String       // Backend'den gelen kimlik doğrulama token'ı
}
