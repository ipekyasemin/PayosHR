//
//  LeaveAccrualView.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.



import SwiftUI

struct LeaveAccrualView: View {
    @StateObject private var viewModel = LeaveAccrualViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Hafif gri arka plan
                Color.gray.opacity(0.3)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 12) {
                        // Hata mesajı
                        if !viewModel.errorMessage.isEmpty {
                            Text(viewModel.errorMessage)
                                .foregroundColor(.red)
                                .padding()
                        }
                        
                        // Hakediş kartları
                        ForEach(viewModel.accruals) { accrual in
                            HStack {
                                // Sol taraf: İzin bilgileri
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(accrual.leaveType)
                                        .font(.headline)
                                    
                                    HStack {
                                        Text("Başlangıç: \(accrual.startYear)")
                                        Text("Bitiş: \(accrual.endYear)")
                                    }
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                    
                                    Text("Hakediş: \(accrual.totalDays) gün, Kalan: \(accrual.remainingDays) gün")
                                        .font(.subheadline)
                                        .foregroundColor(.green)
                                }
                                
                                Spacer()
                                
                                // Düzenle ve Sil butonları
                                VStack(spacing: 8) {
                                    Button(action: {
                                        // Düzenle aksiyonu
                                        print("Düzenle tıklandı: \(accrual.leaveType)")
                                    }) {
                                        Image(systemName: "pencil")
                                            .foregroundColor(.white)
                                            .padding(8)
                                            .background(Color.blue)
                                            .cornerRadius(8)
                                    }
                                    
                                    Button(action: {
                                        // Sil aksiyonu
                                        if let index = viewModel.accruals.firstIndex(where: { $0.id == accrual.id }) {
                                            viewModel.accruals.remove(at: index)
                                        }
                                    }) {
                                        Image(systemName: "trash")
                                            .foregroundColor(.white)
                                            .padding(8)
                                            .background(Color.red)
                                            .cornerRadius(8)
                                    }
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 2)
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("İzin Hakedişlerim")
        }
    }
}

#Preview {
    LeaveAccrualView()
}
