//
//  LeaveView.swift
//  PayosHR
//
//
//  LeaveView.swift
//  PayosH
import SwiftUI

struct LeaveView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
              
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {

                    NavigationLink(destination: LeaveRequestView()) {
                        LeaveButton(title: "İzin Talebi Oluştur", iconName: "calendar.badge.plus", color: .blue)
                    }

                    NavigationLink(destination: LeaveHistoryView()) {
                        LeaveButton(title: "İzin Geçmişlerim", iconName: "clock.arrow.circlepath", color: .green)
                    }

                    NavigationLink(destination: LeaveAccrualView()) {
                        LeaveButton(title: "İzin Hakedişlerim", iconName: "star.fill", color: .yellow)
                    }

                    NavigationLink(destination: HolidayView()) {
                        LeaveButton(title: "Resmi Tatiller", iconName: "calendar", color: .purple)
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Color.gray.opacity(0.3))  // Hafif gri arka plan
            .navigationTitle("İzin İşlemleri")
        }
    }
}

struct LeaveButton: View {
    let title: String
    let iconName: String
    let color: Color

    var body: some View {
        VStack(spacing: 15) {
            Spacer()
            Image(systemName: iconName)
                .resizable()
                .scaledToFit()
                .frame(width: 80, height: 60)   // İkon boyutu optimize edildi
                .padding()
                
                .foregroundColor(color)
                .cornerRadius(12)
            
            Text(title)
                .font(.callout)
                .multilineTextAlignment(.center)
                .foregroundColor(.blue)
            Spacer()
        }
        .frame(maxWidth: .infinity, minHeight: 140)
        .background(Color.white) // Kart daha belirgin
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 6, y: 6) // Hafif gölge
    }
}

#Preview {
    LeaveView()
}
