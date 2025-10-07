//
// PortCheckModels.swift
//

import Foundation

public struct PortCheckResult: Codable, Sendable {
    public let host: String
    public let port: Int
    public let isOpen: Bool
    public let banner: String?
}
