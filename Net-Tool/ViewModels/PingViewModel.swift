//
// PingViewModel.swift
// ViewModel para Ping usando async/await
//

import Foundation
import Combine

@MainActor
final class PingViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case success(PingStatistics)
        case failure(String)

        static func == (lhs: State, rhs: State) -> Bool {
            switch (lhs, rhs) {
            case (.idle, .idle): return true
            case (.loading, .loading): return true
            case (.success, .success): return true
            case (.failure(let a), .failure(let b)): return a == b
            default: return false
            }
        }
    }

    @Published private(set) var state: State = .idle
    @Published var host: String = ""
    @Published var attempts: Int = 4

    private let service: NetworkServiceProtocol

    init(service: NetworkServiceProtocol = NetworkService.shared) {
        self.service = service
    }

    func runPing() {
        Task {
            await performPing()
        }
    }

    func performPing() async {
        guard !host.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            state = .failure("Host vacío")
            return
        }
        state = .loading
        do {
            let stats = try await service.ping(host: host, attempts: attempts)
            state = .success(stats)
        } catch let err as NetworkServiceError {
            state = .failure(String(describing: err))
        } catch {
            state = .failure(error.localizedDescription)
        }
    }

    func reset() {
        state = .idle
    }
}
