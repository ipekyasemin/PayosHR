//
//  APIConfig.swift
//  PayosHR
//
//  Created by yasemin ipek on 14.09.2025.
//

import Foundation

enum APIConfig {
    static let authBase  = URL(string: "https://payoshr-auth.payosfer.local")! //Sunucunun base URL’i, yani domain kısmı.
    static let tokenPath = "connect/token"//Token almak için endpoint yolu.

    static let client_id     = "payoshr-ios" //uygulamanın kimliğini sunucuya bildirir.
    static let client_secret = "746392a-c157-4682-8370-c6d2262d52309"//uygulamanın gizli şifresi.
    static let client_type   = "Confidential client"//OpenIddict veya OAuth2 sisteminde uygulamanın tipi
                                                  //Confidential → secret ile doğrulanan uygulama (mobil veya web)
    static let grant_type    = "password"//Hangi OAuth2 grant türünü kullanacağımızı söylüyor.
                                       // password → kullanıcı adı ve şifre ile direkt token almak istiyoruz.
                                       //  Mantık: Postman’da da password grant kullanıyoruz, Swift kodu Postman ile uyumlu.
    static let scope        = "address email phone profile roles PayosHR"
}   //Token ile hangi izinleri almak istediğimizi belirtiyor.
    //Örnek: email, phone, roles → backend’de hangi verilere erişebileceğimizi kontrol eder.
   //Mantık: Postman ile aynı scope verilmezse token geçersiz veya eksik izinli olur.


/*APIConfig → tüm sabitler tek yerde, tekrar yazmak yok.
Token alma işleminin doğru çalışması için birebir Postman’daki değerleri kullanmak şart.*/
//static let, tek kopya, güvenli, değişmez ve her yerden kolay erişim için tam olarak ihtiyacımız olan şey. Config sabitleri için doğru seçim.
//Tek kopya / ortak kullanım: Bu değerler uygulamanın her yerinde aynı. static olunca tek bir yerde tutulur ve her yerden APIConfig.clientId diye erişirsin.
