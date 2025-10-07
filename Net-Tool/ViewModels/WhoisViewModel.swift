//
// WhoisViewModel.swift
//

import Foundation

@MainActor
final class WhoisViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case success(WhoisResult)
        case failure(String)
    }

    @Published private(set) var state: State = .idle
    @Published var query: String = ""

    private let service: NetworkServiceProtocol

    init(service: NetworkServiceProtocol = NetworkService.shared) {
        self.service = service
    }

    func run() {
        Task { await perform() }
    }

    func perform() async {
        guard !query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            state = .failure("Consulta vacía")
            return
        }
        state = .loading
        do {
            let res = try await (service as! NetworkService).whois(query: query)
            state = .success(res)
        } catch {
            state = .failure(error.localizedDescription)
        }
    }
    func reset() { state = .idle }
}
