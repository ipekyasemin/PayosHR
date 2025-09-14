//
//   LeaveHistoryView.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//


import SwiftUI

struct LeaveHistoryView: View {
    @StateObject private var viewModel = LeaveHistoryViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.3)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(viewModel.leaveHistory) { leave in
                            VStack(alignment: .leading, spacing: 6) {
                                HStack {
                                    Text(leave.leaveType)
                                        .font(.headline)
                                    Spacer()
                                    Text(leave.status)
                                        .font(.subheadline)
                                        .bold()
                                        .foregroundColor(colorForStatus(leave.status))
                                }
                                
                                HStack {
                                    Text("Başlangıç: \(leave.startDate.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                    Spacer()
                                    Text("Bitiş: \(leave.endDate.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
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
            .navigationTitle("İzin Geçmişi")
        }
    }
    
    private func colorForStatus(_ status: String) -> Color {
        switch status {
        case "Onaylandı":
            return .green
        case "Beklemede":
            return .orange
        case "Reddedildi":
            return .red
        default:
            return .gray
        }
    }
}

#Preview {
    LeaveHistoryView()
}
