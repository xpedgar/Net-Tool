//
// TracerouteModels.swift
//

import Foundation

public struct TracerouteHop: Codable, Sendable {
    public let hop: Int
    public let ip: String?
    public let rttMs: Double?
    public let hostname: String?
}

public struct TracerouteResult: Codable, Sendable {
    public let target: String
    public let hops: [TracerouteHop]
}
