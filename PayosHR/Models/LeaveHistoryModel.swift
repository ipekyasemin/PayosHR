//
//  LeaveHistoryModel.swift
//  PayosHR
//
//  Created by yasemin ipek on 4.09.2025.
//
import Foundation

struct LeaveHistoryModel: Identifiable, Codable {
    let id: UUID                  // Her kaydın benzersiz ID’si
    let leaveType: String         // İzin türü (Yıllık İzin, Raporlu İzin vb.)
    let startDate: Date           // İzin başlangıç tarihi
    let endDate: Date             // İzin bitiş tarihi
    let status: String            // İzin durumu (Onaylandı, Beklemede, Reddedildi)
}
//Burada let kullandık çünkü geçmiş izin kayıtları sabit.

//Identifiable → SwiftUI’nin List veya ForEach içinde her satırı ayırt edebilmesi için.
//Codable → Eğer API’den JSON ile izin geçmişlerini çekeceksen kolayca decode/encode edebilirsin.
//Alanlar (id, leaveType, startDate, endDate, status) tam olarak izin geçmişi için gerekli minimum bilgiler.
