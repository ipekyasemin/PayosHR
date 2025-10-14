//
//  PayosHRApp.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

/*import SwiftUI

@main
struct PayosHRApp: App {
    var body: some Scene {
        WindowGroup {
            LoginView()
        }
    }
}*/
import SwiftUI

@main
struct PayosHRApp: App {                                            // Uygulama giriş noktası
    var body: some Scene {
        WindowGroup {
            NavigationStack { LoginView() }                          // İlk ekran: Login
        }
    }
}
