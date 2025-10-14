//
//  AuthService.swift
//  PayosHR
//
//  Created by yasemin ipek on 2.09.2025.
//


import Foundation

struct TookenResponse: Decodable {//Bu protokol sayesinde JSON’dan Swift objesine   çevirebiliyoruz.
    //Sunucu login isteğine cevap olarak JSON döndüğünde ({"access_token": "eyJhbGciOi..."}), bunu direkt Swift objesi olarak alabiliyoruz.
    let access_token: String//Buradaki access_token alanı, JSON’daki "access_token" ile birebir eşleşiyor.
    //Böylece JSONDecoder().decode(TokenResponse.self, from: data) dediğimizde JSON otomatik olarak bu alana aktarılıyor.
}

enum NetworkError: Error, LocalizedError {
    case badStatus(Int), decoding, transport(Error), noData
    var errorDescription: String? {
        switch self {
        case .badStatus(let c): return "Sunucu hata kodu: \(c)"
        case .decoding:         return "Yanıt çözümlenemedi."
        case .transport(let e): return "Ağ hatası: \(e.localizedDescription)"
        case .noData:           return "Sunucudan veri gelmedi."
        }
    }/*
       `badStatus(Int)`-> Sunucu HTTP kodu 200–299 dışında döndüğünde. Örn: 401, 500.
       `decoding`->  Sunucudan gelen JSON, Swift modeline (`TokenResponse`) dönüştürülemediğinde.
      `transport(Error)`->İnternet bağlantısı, timeout gibi URLSession hataları.
      `noData` ->Sunucudan hiç veri gelmediğinde.
*/
}

protocol AuthServicing {
    func requestToken(tenant: String, username: String, password: String) async throws -> TokenResponse}/*Swift’te protocol → “bir şeyin ne yapması gerektiğini” tanımlar, nasıl yapacağını değil.yani burada diyoruz ki:
       “Bir AuthServicing nesnesi, token almak için requestToken fonksiyonuna sahip olmalı.”*/

final class AuthService: AuthServicing {//AuthService → token almak için yazdığımız servis sınıfı.: AuthServicing → bu sınıfın AuthServicing protokolünü uyguladığını söylüyoruz.
    private let session: URLSession = {//URLSession → iOS’ta internet üzerinden veri alışverişi yapan sınıf
        let cfg = URLSessionConfiguration.default //cfg URLSession için ayarları tutan bir konfigürasyon nesnesi..default → Apple’ın sağladığı standart ayarlarla başlıyor
        cfg.waitsForConnectivity = true //Eğer cihaz internet bağlantısı yoksa, URLSession hemen hata fırlatmaz
                                        // Bağlantı gelene kadar bekler (ör. Wi-Fi’ye bağlanınca devam eder)
        cfg.timeoutIntervalForRequest = 60 //Tek bir HTTP isteği en fazla 20 saniye içinde yanıtlanmalı
        cfg.timeoutIntervalForResource = 120 //Tüm indirme/yükleme işlemi en fazla 60 saniye sürebilir

        #if DEBUG
        return URLSession(configuration: cfg, delegate: DevSessionDelegate(), delegateQueue: nil)
        #else //DevSessionDelegate() → kendi yazdığımız bir delegate, genelde self-signed (güvenlik sertifikası olmayan) sunucuları kabul etmek için kullanılır.

        return URLSession(configuration: cfg) //Burada delegate yok, yani güvenlik tamamen Apple’ın kurallarına göre çalışıyor.
        #endif
    }()

    func requestToken(tenant: String, username: String, password: String) async throws -> TokenResponse {
        //async → bu fonksiyon asenkron çalışıyor (bekleme olmadan ağ isteği yapılabilir).
        // throws → hata fırlatabilir (try ile çağrılmalı).
       // dönüş tipi → TokenResponse (sunucudan gelen token objesi).
        let url = APIConfig.authBase.appendingPathComponent(APIConfig.tokenPath)
       // APIConfig.authBase → temel URL (ör: https://payoshr-auth.payosfer.local).
       // APIConfig.tokenPath → token almak için kullanılan endpoint (ör: /connect/token).
        //.appendingPathComponent → ikisini birleştirir → tam URL elde edilir.

        let tenantTrim = tenant.trimmingCharacters(in: .whitespacesAndNewlines)
        let userTrim   = username.trimmingCharacters(in: .whitespacesAndNewlines)
        let passTrim   = password.trimmingCharacters(in: .whitespacesAndNewlines)
        //Kullanıcının girdiği tenant, username, password değerlerinden boşluk ve \n gibi fazlalıkları temizliyoruz.

        let bodyString = TokenRequest(
            client_id: APIConfig.client_id,
            client_secret: APIConfig.client_secret,
            client_type: APIConfig.client_type,
            scope: APIConfig.scope,
            grant_type: APIConfig.grant_type,
            username: userTrim,
            password: passTrim
        ).urlEncodedString(usePlusForSpace: true) //.urlEncodedString → bu parametreleri x-www-form-urlencoded formatında string haline getiriyor.

        var req = URLRequest(url: url) //URLRequest → isteğin tüm detaylarını tutuyor.
        req.httpMethod = "POST" //httpMethod = "POST" → sunucuya veri gönderiyoruz.
        req.httpBody   = bodyString.data(using: .utf8)
        req.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        req.setValue(tenantTrim, forHTTPHeaderField: "__tenant") // ⚠️ Postman ile eşleşiyor

        do {
            let (data, resp) = try await session.data(for: req) //session.data(for: req) → az önce hazırladığımız req (URLRequest) ile sunucuya POST isteği gönderiyor.
            // data → sunucunun gönderdiği cevabın body’si (genelde JSON).
            //resp → yanıtın meta bilgisi (status code, header’lar vb.).
            //try await → bu işlem asenkron ve hata fırlatabilir.
            guard let http = resp as? HTTPURLResponse else { throw NetworkError.noData }
            //resp her zaman HTTPResponse olmayabilir (teoride farklı bir protokol olabilir).
           //HTTP değilse → NetworkError.noData hatası atıyoruz.
            guard (200...299).contains(http.statusCode) else {
                #if DEBUG
                print("HTTP Status:", http.statusCode)
                print("Error body:", String(data: data, encoding: .utf8) ?? "—")
                #endif
                throw NetworkError.badStatus(http.statusCode)
                /*HTTP status code 200–299 aralığındaysa başarı (ör: 200 OK).
                Değilse hata var:
                Debug modda status code ve hata body’sini konsola yazdırıyoruz.
                NetworkError.badStatus(http.statusCode) ile hata fırlatıyoruz.*/
            }
            return try JSONDecoder().decode(TokenResponse.self, from: data)
            /*data (JSON string) → TokenResponse modeline çevriliyor.
             Eğer JSON beklenen formata uymazsa decoding hatası fırlatır.
             Başarılı olursa fonksiyon buradan TokenResponse döndürür.*/
        } catch let e as URLError {
            /*Eğer hata bir URLError ise (örneğin internet yok, bağlantı zaman aşımı) → özel olarak yakalanır ve NetworkError.transport(e) olarak fırlatılır.
             Diğer tüm hatalar → doğrudan fırlatılır (throw error).*/
            #if DEBUG
            print("URLError:", e.code.rawValue, e.code)
            #endif
            throw NetworkError.transport(e)
        } catch {
            throw error
        }
    }
}
/*catch let e as URLError ne demek?
 do { ... } bloğunda bir hata (throw) olursa, catch ile yakalıyoruz.
 let e as URLError → Hata URLError tipindeyse, onu e değişkenine ata.
 Yani sadece internet bağlantısı, timeout, host bulunamadı gibi ağ hatalarını yakalıyoruz.
 2️⃣ throw NetworkError.transport(e) ne yapıyor?
 Yakalanan URLError’ı kendi NetworkError enum’ımıza çeviriyoruz.
 Böylece bütün hataları tek bir tip üzerinden yönetebiliyoruz (NetworkError.transport).
 3️⃣ catch { throw error }
 Eğer hata başka bir tipteyse (örn. JSON decode hatası), onu olduğu gibi fırlatıyoruz.
 Bu sayede bilinmeyen veya farklı hataları da kaçırmamış oluyoruz.
 Özet mantık
 Ağ hatası mı? → NetworkError.transport(e) olarak dön.
 Diğer tüm hatalar → olduğu gibi fırlat.
 Yani e burada URLError tipindeki hatayı temsil eden değişken.*/
