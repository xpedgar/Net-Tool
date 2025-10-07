//
// WhoisModels.swift
//

import Foundation

public struct WhoisResult: Codable, Sendable {
    public let query: String
    public let registrar: String?
    public let creationDate: String?
    public let updatedDate: String?
    public let expirationDate: String?
    public let nameServers: [String]?
    public let raw: String?
}
