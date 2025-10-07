//
// PortCheckViewModel.swift
//

import Foundation

@MainActor
final class PortCheckViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case success(PortCheckResult)
        case failure(String)
    }

    @Published private(set) var state: State = .idle
    @Published var host: String = ""
    @Published var port: Int = 80

    private let service: NetworkServiceProtocol

    init(service: NetworkServiceProtocol = NetworkService.shared) {
        self.service = service
    }

    func run() {
        Task {
            await perform()
        }
    }

    func perform() async {
        guard !host.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            state = .failure("Host vacío")
            return
        }
        state = .loading
        do {
            let res = try await (service as! NetworkService).portCheck(host: host, port: port)
            state = .success(res)
        } catch {
            state = .failure(error.localizedDescription)
        }
    }

    func reset() { state = .idle }
}
