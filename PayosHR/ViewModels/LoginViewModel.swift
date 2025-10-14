//
//  LoginViewModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 9.09.2025.
//
import Foundation

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var tenant   = ""
    @Published var username = ""
    @Published var password = ""

    @Published var token: String? //başarılı girişte alınan token
    @Published var errorMessage: String?//giriş sırasında oluşan hatalar
    @Published var isLoggedIn = false//giriş sırasında oluşan hatalar

    private let auth: AuthServicing//AuthService veya başka bir AuthServicing implementasyonu
    private let keychain = KeychainService()//AuthService veya başka bir AuthServicing implementasyonu
    /*private let auth: AuthServicing → Daha önce AuthService sayfasında tanımladığımız AuthServicing protokolüne bağlıyor.
     AuthServicing protokolü, requestToken fonksiyonunu tanımlıyor.
     AuthService da bu protokolü implement ediyor.
     Yani burada auth değişkeni AuthService’in kendisi veya protokolü implement eden başka bir servis olabilir.
     private let keychain = KeychainService() → Daha önce yazdığımız KeychainService sınıfı.
     Token’ı saklamak, okumak ve silmek için kullanılıyor.
     Özetle:
     auth → backend’e token almak için istek atıyor.
     keychain → alınan token’ı güvenli şekilde cihazda saklıyor.
     Yani evet, bu kısım diğer sayfalarda tanımladığımız sınıflardan geliyor, tekrar tanımlamıyoruz, sadece ViewModel içinde kullanmak için bir örnek oluşturuyoruz.*/

    init(auth: AuthServicing = AuthService()) {
        self.auth = auth
    }

    func login() async {
        /*async → Bu fonksiyon asenkron, yani await ile çağrılır.
         Çünkü backend’e token almak için internet üzerinden istek yapıyoruz ve bu zaman alabilir.
*/
        do {
            let res = try await auth.requestToken(tenant: tenant, username: username, password: password)
            token = res.access_token //Sunucudan gelen token’ı ViewModel’deki token değişkenine atıyoruz.
            /*auth.requestToken(...) → AuthService veya başka bir AuthServicing implementasyonu ile token isteği atıyoruz.
             await → Bu işlemin bitmesini bekliyoruz.
             try → Hata çıkarsa catch bloğuna düşecek.
             res → Sunucudan gelen TokenResponse (içinde access_token var).
*/
            do { try keychain.save(token: res.access_token) } catch { print("Keychain kayıt hatası:", error) }
            /*Token’ı Keychain’e kaydediyoruz.Eğer kaydetme sırasında hata olursa, sadece konsola yazdırıyoruz.
              Böylece güvenli bir şekilde cihazda saklanıyor ve kullanıcı tekrar giriş yapmak zorunda kalmıyor.*/
            errorMessage = nil//Token’ı Keychain’e kaydediyoruz.
            //Eğer kaydetme sırasında hata olursa, sadece konsola yazdırıyoruz.
           // Böylece güvenli bir şekilde cihazda saklanıyor ve kullanıcı tekrar giriş yapmak zorunda kalmıyor.
            isLoggedIn = true
        } catch {
            token = nil
            isLoggedIn = false
            errorMessage = (error as? LocalizedError)?.errorDescription ?? error.localizedDescription
            /*Eğer bir hata oluşursa:
             Token’ı sil
             Kullanıcı giriş yapmamış olarak işaretle
             Hata mesajını kullanıcıya göstermek için errorMessage’a ata*/
        }
    }

    func loadSavedToken() {//Daha önce Keychain’e kaydedilmiş token’ı cihaz açıldığında veya ViewModel oluşturulduğunda yüklemek.
        do { token = try keychain.readToken() } /*daha önce Keychain’e kaydedilmiş access token’ı okumaya çalışıyor.
        Eğer token varsa, ViewModel’deki token değişkenine atıyor.
        Bu sayede kullanıcı daha önce giriş yapmışsa tekrar login ekranı gösterilmeden token kullanılabilir.*/
        catch { print("Keychain okuma hatası:", error); token = nil }
        /*Eğer Keychain okuma sırasında bir hata olursa:
        Konsola hatayı yazdır
        Token’ı nil yap → kullanıcı giriş yapmamış gibi davran*/
    }
}
