//
// Models/NetworkDetailsModel.swift
//

import Foundation

struct NetworkDetailsModel {
    var ip: String
    var isp: String?
    var country: String?
    var region: String?
    var city: String?
    var lat: Double?
    var lon: Double?
}

enum NetworkState {
    case idle
    case loading
    case success(NetworkDetailsModel)
    case failure(String)
}
