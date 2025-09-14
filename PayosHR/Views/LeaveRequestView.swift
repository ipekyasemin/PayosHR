//
//  LeaveRequestView.swift
import SwiftUI

struct LeaveRequestView: View {
    @StateObject private var viewModel = LeaveRequestViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.3)
                    .ignoresSafeArea()
                
                Form {
                    // İzin Türü
                    Section(header: Text("İzin Türü").foregroundColor(.blue)) {
                        Picker("İzin Türü Seçin", selection: $viewModel.leaveType) {
                            ForEach(viewModel.leaveTypes, id: \.self) { type in
                                Text(type).tag(type) // ← Tag eklendi
                            }
                        }
                        .pickerStyle(DefaultPickerStyle())
                    }
                    
                    // Başlangıç Tarihi
                    Section(header: Text("Başlangıç Tarihi").foregroundColor(.blue)) {
                        DatePicker("Başlangıç", selection: $viewModel.startDate, displayedComponents: .date)
                    }
                    
                    // Bitiş Tarihi
                    Section(header: Text("Bitiş Tarihi").foregroundColor(.blue)) {
                        DatePicker("Bitiş", selection: $viewModel.endDate, displayedComponents: .date)
                    }
                    
                    // İş Günü Sayısı
                    Section(header: Text("İş Günü Sayısı").foregroundColor(.blue)) {
                        Text("\(viewModel.workingDays) iş günü")
                            .foregroundColor(.gray)
                    }
                    
                    // Lokasyon
                    Section(header: Text("Lokasyon / Departman").foregroundColor(.blue)) {
                        TextField("Örn: İstanbul Ofis", text: $viewModel.location)
                    }
                    
                    // Açıklama
                    Section(header: Text("Açıklama (Opsiyonel)").foregroundColor(.blue)) {
                        TextField("Opsiyonel açıklama", text: $viewModel.description)
                    }
                    
                    // Hata Mesajı
                    if !viewModel.errorMessage.isEmpty {
                        Section {
                            Text(viewModel.errorMessage)
                                .foregroundColor(.red)
                        }
                    }
                    
                    // Gönder Butonu
                    Section {
                        Button(action: {
                            viewModel.createLeaveRequest()
                        }) {
                            Text("İzin Talebini Gönder")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                        .listRowBackground(Color.clear)
                    }
                }
                .scrollContentBackground(.hidden) // Form’un default arka planını gizler
            }
            .navigationTitle("İzin Talebi")
            .alert(item: $viewModel.leaveRequest) { request in
                Alert(
                    title: Text("Başarılı"),
                    message: Text("İzin talebiniz oluşturuldu ✅"),
                    dismissButton: .default(Text("Tamam"))
                )
            }
        }
    }
}

#Preview {
    LeaveRequestView()
}



#Preview {
    LeaveRequestView()
}

