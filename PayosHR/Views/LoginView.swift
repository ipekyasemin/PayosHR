//
//  LoginView.swift
//  PayosHR
//
//  Created by yasemin ipek on 9.09.2025.
//
import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    
    var body: some View {
        ZStack {
            // Arka plan uygulamadaki gri renk
            Color.gray.opacity(0.3)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                
                // Başlık
                Text("PayosHR")
                   .font(.system(size: 40, weight: .bold))
                        .overlay(
                        LinearGradient(
                 gradient: Gradient(colors: [.blue, .purple]),startPoint: .leading,endPoint: .trailing)).mask(
                                   Text("PayosHR")
                                .font(.system(size: 40, weight: .bold))
                                    )
                                    .padding(.top, 60)
                // Input alanları
                VStack(spacing: 20) {
                    
                    HStack {
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.gray)
                        TextField("E-mail adresinizi girin", text: $viewModel.email)
                            .autocapitalization(.none)
                            .keyboardType(.emailAddress)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    
                    
                    HStack {
                        Image(systemName: "lock.fill")
                            .foregroundColor(.gray)
                        SecureField("Şifrenizi girin", text: $viewModel.password)
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(12)
                    
                }
                .padding(.horizontal)
                
                // Hata mesajı
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .font(.footnote)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
                
                // Giriş butonu
                Button(action: {
                    viewModel.login()
                }) {
                    Text("Giriş Yap")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                        .shadow(radius: 3)
                }
                .padding(.horizontal)
                .fullScreenCover(isPresented: $viewModel.isLoggedIn) {
                            ContentView() // Tabbar burada geliyor
                        }
                Spacer()
            }
        }
        .fullScreenCover(isPresented: $viewModel.isLoggedIn) {
            HomeView()
        }
    }
}

#Preview {
    LoginView()
}
