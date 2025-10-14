//
//  KeychainService.swift
//  PayosHR
//
//  Created by yasemin ipek on 14.09.2025.
//
import Foundation
import Security //iOS/macOS’ta Keychain API'lerini kullanabilmek için gerekli framework.

enum KeychainError: Error { case unexpectedStatus(OSStatus) } //Eğer Keychain işlemleri (SecItemAdd, SecItemCopyMatching, SecItemDelete) beklenmedik bir hata kodu döndürürse, bu enum kullanılacak.
   //OSStatus → Apple’ın sistem fonksiyonlarından dönen hata kodlarının tipidir.

final class KeychainService {
    private let service = "com.payosHR.auth"
    private let account = "authToken" //Keychain’de aynı servis altında farklı veriler olabilir. Bu yüzden her kayda bir account (hesap) adı verilir. Burada "authToken".

    func save(token: String) throws {
        try deleteToken() /*Yeni bir token kaydetmeden önce, varsa eski kaydı siliyor.
        Çünkü Keychain’de aynı service + account için 2 kayıt olamaz.
        Eğer eski kayıt duruyorsa, önce deleteToken() ile silinip temiz bir başlangıç yapılır*/
        let q: [String: Any] = [ //q) aslında bir sorgu parametresi.
            kSecClass as String: kSecClassGenericPassword, //Kaydedilecek şey bir parola / secret veri. (Keychain’de sertifika, anahtar gibi farklı sınıflar da var, biz şifre saklıyoruz.)
            kSecAttrService as String: service,//Az önce tanımladığımız "com.payosHR.auth". Yani bu verinin hangi servis için olduğunu belirtir.
            kSecAttrAccount as String: account,//authToken". Bu servisin hangi kullanıcı/veri için olduğunu gösterir.
            kSecValueData as String: Data(token.utf8) //Kaydedilecek asıl veri. Burada token string’i UTF-8 formatına çevrilip binary data olarak saklanıyor.
        ]
        let s = SecItemAdd(q as CFDictionary, nil)
        /*Apple’ın Security framework fonksiyonu:
        SecItemAdd → Keychain’e yeni bir kayıt ekler.
        Parametre: q (sözlüğü CFDictionary tipine dönüştürüp gönderiyoruz).
        İkinci parametre (nil) → Eklenen kaydın referansını geri almak istersek kullanılabilir, ama burada gerek yok*/

        guard s == errSecSuccess else { throw KeychainError.unexpectedStatus(s) }
       /* SecItemAdd başarılı olursa errSecSuccess döner.
        Eğer başarısız olursa:
        Hata kodunu (OSStatus) yakalar.
        Bizim KeychainError.unexpectedStatus(s) hatasını fırlatır.*/
        /*Varsa eski token’ı siliyor.
         Yeni token’ı Keychain’e güvenli bir şekilde kaydediyor.
         Hata olursa yakalayıp dışarıya fırlatıyor.*/
    }

    func readToken() throws -> String? {
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,//Şifre/token sınıfında veri arıyoruz.
            kSecAttrService as String: service,//"com.payosHR.auth" → Bu servis için kayıtlı veri.
            kSecAttrAccount as String: account,//"authToken" → Bu hesabın token verisi
            kSecReturnData as String: true,//Bulunan verinin kendisini (Data olarak) döndür.
            kSecMatchLimit as String: kSecMatchLimitOne//En fazla 1 kayıt döndür (aynısından fazla olabilir ama biz sadece ilkini istiyoruz).
        ]
        var out: AnyObject?
        let s = SecItemCopyMatching(q as CFDictionary, &out)//SecItemCopyMatching → Keychain’de arama yapan fonksiyon
        /*q → Arama kriteri.
        out → Sonuç buraya yazılıyor (referans ile).
        Eğer kayıt bulunursa, out değişkeni içinde token’in Data hali gelir.*/

        if s == errSecItemNotFound { return nil }
        /*Eğer kayıt bulunmazsa → nil döndür.
         (Yani cihazda hiç token kaydedilmemişse, uygulama bunu böyle anlayacak.)*/
        guard s == errSecSuccess, let data = out as? Data else { throw KeychainError.unexpectedStatus(s) }
        /*Eğer işlem başarılı (errSecSuccess) VE sonuç Data tipindeyse → devam et.
          Değilse → hata fırlat (KeychainError.unexpectedStatus).*/
        return String(data: data, encoding: .utf8)
        /*Kaydedilen token aslında String idi (ama UTF-8 Data olarak saklanmıştı).
          Şimdi geri alırken Data → String dönüşümü yapıyoruz.
         Sonuç: String? yani opsiyonel string.*/
    }

    func deleteToken() throws {
        let q: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,//Şifre/token sınıfındaki bir öğeyi sileceğiz.
            kSecAttrService as String: service,//Bu servise ait kayıtlar.
            kSecAttrAccount as String: account//Bu hesap için saklanan token.
        ]
        let s = SecItemDelete(q as CFDictionary)
        /*SecItemDelete → Keychain’den öğe silmeye yarayan fonksiyon.
         q sözlüğünü kriter olarak alıyor.
         Eğer böyle bir kayıt varsa siliyor.
         Sonucu s değişkenine (OSStatus kodu) döndürüyor.*/
        guard s == errSecSuccess || s == errSecItemNotFound else { throw KeychainError.unexpectedStatus(s) }
        /*Burada 2 durum normal kabul ediliyor:
         errSecSuccess → Silme işlemi başarılı oldu.
         errSecItemNotFound → Silinecek öğe zaten yoktu. Bu da hata değil. 
         Eğer başka bir hata kodu dönerse → throw KeychainError.unexpectedStatus(s) ile hata fırlatılıyor.
*/
    }
}
/*🔹 Neden Keychain?
 iOS’ta hassas veriler (şifre, token, kredi kartı bilgisi) düz UserDefaults’ta saklanmaz.
 Bunun yerine Apple’ın sağladığı Keychain kullanılır.
 Keychain şunları sağlar:
 Güvenli (şifrelenmiş) saklama
 Uygulama silinse bile bazen kalıcı olabilir
 Başka uygulamalar okuyamaz*/
