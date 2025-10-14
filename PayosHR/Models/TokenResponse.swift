//
//  TokenResponse.swift
//  PayosHR
//
//  Created by yasemin ipek on 14.09.2025.
//

import Foundation

// Sunucudan dönen token yanıtı
struct TokenResponse: Decodable {
    let access_token: String//access_token → sunucunun gönderdiği access_token alanını buraya yazar.
    
    }
