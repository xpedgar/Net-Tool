//
// TracerouteViewModel.swift
//

import Foundation

@MainActor
final class TracerouteViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case success(TracerouteResult)
        case failure(String)
    }

    @Published private(set) var state: State = .idle
    @Published var host: String = ""

    private let service: NetworkServiceProtocol

    init(service: NetworkServiceProtocol = NetworkService.shared) {
        self.service = service
    }

    func runTraceroute() {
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
            let res = try await (service as! NetworkService).traceroute(to: host)
            state = .success(res)
        } catch {
            state = .failure(error.localizedDescription)
        }
    }

    func reset() { state = .idle }
}
