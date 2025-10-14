//
//  LoginView.swift
//  PayosHR
//
//  Created by yasemin ipek on 9.09.2025.
//
import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()/*ViewModel’i burada oluşturuyoruz ve StateObject ile bağlıyoruz.
    SwiftUI, vm içindeki @Published değişkenlerde bir değişiklik olursa otomatik olarak UI’ı günceller.
    Yani kullanıcı login yaptığında token veya hata mesajı UI’da hemen görünür*/

    var body: some View {
        VStack(spacing: 16) {
            TextField("Tenant (örn: Terzi)", text: $viewModel.tenant)
                .textInputAutocapitalization(.none)
                .autocorrectionDisabled(true)
                .textFieldStyle(.roundedBorder)

            TextField("Kullanıcı / E-posta", text: $viewModel.username)
                .textInputAutocapitalization(.none)
                .autocorrectionDisabled(true)
                .textFieldStyle(.roundedBorder)

            SecureField("Şifre", text: $viewModel.password)
                .textFieldStyle(.roundedBorder)

            Button("Giriş Yap") { Task { await viewModel.login() } }
                .buttonStyle(.borderedProminent)/*Task { await ... } kullandık çünkü login() fonksiyonu async (ağ isteği yapıyor, beklememiz gerekiyor).
                    Yani kullanıcı “Giriş Yap”a tıkladığında, sunucuya token isteği atılıyor.*/
                .disabled(viewModel.tenant.isEmpty || viewModel.username.isEmpty || viewModel.password.isEmpty)

            if let token = viewModel.token, !token.isEmpty {
                Text("✅ Token alındı ve Keychain’e yazıldı.")
                    .font(.footnote).foregroundStyle(.green)//Eğer viewModel.token doluysa (yani login başarılı ve token geldi) ekranda yeşil bir onay mesajı gösteriyor.
               // Kullanıcıya token’ın başarılı bir şekilde alındığını ve Keychain’e kaydedildiğini bildiriyor.
            }

            if let err = viewModel.errorMessage {
                Text(err).foregroundColor(.red).font(.caption)
            }
        }
        .padding()
        .onAppear { viewModel.loadSavedToken() }
        .navigationTitle("PayosHR Giriş")
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Kapat") {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                                    to: nil, from: nil, for: nil)
                }
            }
        }
        .fullScreenCover(isPresented: $viewModel.isLoggedIn) {//viewModel.isLoggedIn değişkeni true olunca HomeView ekrana açılır.

            HomeView()
        }
    }
}

#Preview { LoginView() }
