//
//  ContentView.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//
import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            NavigationStack {
                HomeView()
                    .navigationTitle("Ana Sayfa")
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Ana Sayfa")
            }

            NavigationStack {
                LeaveView()
                    .navigationTitle("İzin İşlemleri")
            }
            .tabItem {
                Image(systemName: "doc.text.fill")
                Text("İzin İşlemleri")
            }

         /*  NavigationStack {
             ProfileView()
                  .navigationTitle("Bilgilerim")
         }*/
            .tabItem {
                Image(systemName: "person.crop.circle.fill")
                Text("Bilgilerim")
            }

            NavigationStack {
                CompanyView()
                    .navigationTitle("Şirket")
            }
            .tabItem {
                Image(systemName: "building.2.fill")
                Text("Şirket")
            }

            NavigationStack {
                SettingsView()
                    .navigationTitle("Ayarlar")
            }
            .tabItem {
                Image(systemName: "gearshape.fill")
                Text("Ayarlar")
            }
        }
        .accentColor(.blue)
    }
}

#Preview {
    ContentView()
}
