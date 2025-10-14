//
//  TokenRequest.swift
//  PayosHR
//
//  Created by yasemin ipek on 14.09.2025.
//

import Foundation

struct TokenRequest { /*Neden bu struct’ı yazdık? Sunucuya token almak için POST isteği atarken bir body göndermemiz gerekiyor.*/
    let client_id: String
    let client_secret: String
    let client_type: String
    let scope: String
    let grant_type: String
    let username: String
    let password: String

    func urlEncodedString(usePlusForSpace: Bool = false) -> String { /*urlEncodedString(usePlusForSpace: Bool = false)
        Bu fonksiyonun temel amacı, token almak için sunucuya göndereceğimiz POST body’sini oluşturmak. urlEncodedString() sana string döndürür.*/
        var comps = URLComponents()//URLComponents → Swift’in URL parçalarını güvenli şekilde yönetmek için kullanılır.
        comps.queryItems = [ //queryItems → "name=value" çiftlerini tutar.
            .init(name: "client_id",     value: client_id),
            .init(name: "client_secret", value: client_secret),
            .init(name: "client_type",   value: client_type),
            .init(name: "scope",         value: scope),
            .init(name: "grant_type",    value: grant_type),
            .init(name: "username",      value: username),
            .init(name: "password",      value: password),
        ]
        let enc = comps.percentEncodedQuery ?? "" //comps.queryItems ile daha önce oluşturduğumuz tüm "name=value" çiftlerini alıyor.
        //Yani enc backend’e göndereceğin POST body’nin string hali.
        //Sonraki adımda Data(enc.utf8) yapıp httpBody içine koyuyoruz.

        return usePlusForSpace ? enc.replacingOccurrences(of: "%20", with: "+") : enc
    }

    func urlEncodedBody(usePlusForSpace: Bool = false) -> Data {//urlEncodedBody() direkt body olarak kullanabileceğin Data döndürür.
        Data(urlEncodedString(usePlusForSpace: usePlusForSpace).utf8)
    }
}
//comps.queryItems → parametreleri toplar (name=value)
//percentEncodedQuery → URL güvenli hâle getirir
//replacingOccurrences(of: "%20", with: "+") → Postman ile uyum için boşlukları + yapar
//Sonuç → sunucuya gönderilecek doğru formatta string

/*TokenRequest struct’ını yazmamızın amacı: backend’e login için POST isteği atarken göndereceğimiz body’yi düzenli ve güvenli bir şekilde hazırlamak.
Backend’e direkt username ve password gönderiyoruz.
OAuth2 için gerekli ekstra alanlar da var: client_id, client_secret, grant_type, scope gibi.
Bu parametreleri tek bir yapı içinde toplamak işimizi kolaylaştırıyor.*/
//TokenRequest struct’ını yazmamızın amacı: backend’e login için POST isteği atarken göndereceğimiz body’yi düzenli ve güvenli bir şekilde hazırlamak.
//application/x-www-form-urlencoded nedir?
//Bu veri formatı POST body’de veri gönderirken standart bir yöntemdir.
//Temel mantık: key=value&key2=value2 şeklinde verileri tek bir string’e çevirir.

//tokenRequest’in urlEncodedBody() fonksiyonu tam olarak bunu yapıyor, yani senin için string’i ve data’yı hazır hâle getiriyor.


/*urlEncodedString() → string üretir (key=value&key2=value2)
urlEncodedBody() → string’i Data’ya çevirir
URLRequest → Data’yı httpBody olarak ekler, header’ları ayarlar*/
