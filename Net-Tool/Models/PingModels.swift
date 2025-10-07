//
// PingModels.swift
// Refactor: modelos para Ping
//

import Foundation

public struct PingStatistics: Codable, Sendable {
    public let host: String
    public let transmitted: Int
    public let received: Int
    public let lossPercent: Double
    public let minMs: Double?
    public let maxMs: Double?
    public let avgMs: Double?
    public let timesMs: [Double]

    public init(host: String,
                transmitted: Int,
                received: Int,
                lossPercent: Double,
                minMs: Double?,
                maxMs: Double?,
                avgMs: Double?,
                timesMs: [Double]) {
        self.host = host
        self.transmitted = transmitted
        self.received = received
        self.lossPercent = lossPercent
        self.minMs = minMs
        self.maxMs = maxMs
        self.avgMs = avgMs
        self.timesMs = timesMs
    }
}
