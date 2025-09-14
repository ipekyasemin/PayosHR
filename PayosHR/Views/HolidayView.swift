//
//  HolidayView.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//

import SwiftUI

struct HolidayView: View {
    @StateObject private var viewModel = HolidayViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.gray.opacity(0.3)
                    .ignoresSafeArea()
                
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(viewModel.holidays) { holiday in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(holiday.name)
                                    .font(.headline)
                                
                                HStack {
                                    Text("Başlangıç: \(holiday.startDate.formatted(date: .abbreviated, time: .omitted))")
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                    
                                    Spacer()
                                    
                                    Text("Bitiş: \(holiday.endDate.formatted(date: .abbreviated, time: .omitted))")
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
            .navigationTitle("Resmi Tatiller")
        }
    }
}

#Preview {
    HolidayView()
}

