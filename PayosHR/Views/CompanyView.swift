//
//  CompanyView.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//

import SwiftUI

struct CompanyView: View {
    @StateObject private var viewModel = CompanyViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.3) // Arka plan gri
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        
                        // Başlık
                        Text("Şirket Bilgileri")
                            .font(.title2)
                            .bold()
                            .padding(.bottom, 10)
                        
                        if let company = viewModel.company {
                            
                            // Logo
                          /*if let url = URL(string: company.logoURL) {
                                AsyncImage(url: url) { image in
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 120, height: 120)
                                        .clipShape(RoundedRectangle(cornerRadius: 20))
                                        .shadow(radius: 5)
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(maxWidth: .infinity, alignment: .center)
                            } */
                            
                            // Bilgiler
                            CompanyRow(title: "Firma Adı:", value: company.name)
                            CompanyRow(title: "Vergi Dairesi:", value: company.taxOffice)
                            CompanyRow(title: "Vergi No:", value: company.taxNumber)
                            CompanyRow(title: "Adres:", value: company.address)
                            CompanyRow(title: "Telefon:", value: company.phone)
                            CompanyRow(title: "E-mail:", value: company.email)
                            
                        } else if !viewModel.errorMessage.isEmpty {
                            Text(viewModel.errorMessage)
                                .foregroundColor(.red)
                        } else {
                            ProgressView("Yükleniyor...")
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Şirket")
        }
    }
}

// Tek satırlık bilgi için küçük kart görünümü
struct CompanyRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text(title)
                .foregroundColor(.blue)
                .frame(width: 120, alignment: .leading)
            Text(value)
                .foregroundColor(.gray)
                .multilineTextAlignment(.leading)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, y: 2)
    }
}

#Preview {
    CompanyView()
}
