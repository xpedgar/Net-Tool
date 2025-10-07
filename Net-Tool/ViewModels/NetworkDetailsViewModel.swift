//
// ViewModels/NetworkDetailsViewModel.swift
//

import Foundation
import Combine

final class NetworkDetailsViewModel: ObservableObject {
    // Publisher explícito para asegurar conformidad en cualquier toolchain
    let objectWillChange = ObservableObjectPublisher()

    @Published var ip: String = ""
    @Published var state: NetworkState = .idle

    private var cancellables = Set<AnyCancellable>()

    init() { }

    func run() {
        guard !ip.isEmpty else { return }
        state = .loading

        // Simulación de fetch (reemplaza por tu llamada real)
        DispatchQueue.global(qos: .userInitiated).asyncAfter(deadline: .now() + 1.5) { [weak self] in
            guard let self = self else { return }

            let details = NetworkDetailsModel(
                ip: self.ip,
                isp: "ISP Ejemplo",
                country: "México",
                region: "CDMX",
                city: "Ciudad de México",
                lat: 19.4326,
                lon: -99.1332
            )

            DispatchQueue.main.async {
                self.state = .success(details)
            }
        }
    }

    func reset() {
        ip = ""
        state = .idle
    }
}
