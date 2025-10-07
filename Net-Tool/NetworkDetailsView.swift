//
// NetworkDetailsView.swift
//

import SwiftUI
import Combine

// Modelo de datos
struct NetworkDetailsModel {
    var ip: String
    var isp: String?
    var country: String?
    var region: String?
    var city: String?
    var lat: Double?
    var lon: Double?
}

// Estado de la búsqueda
enum NetworkState {
    case idle
    case loading
    case success(NetworkDetailsModel)
    case failure(String)
}

// Vista principal
struct NetworkDetailsView: View {
    @StateObject private var vm = NetworkDetailsViewModel()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("IP")) {
                    TextField("IP", text: $vm.ip)
                        .keyboardType(.numbersAndPunctuation)
                }

                Section {
                    HStack {
                        Button("Buscar", action: vm.run)
                            .disabled({
                                if case .loading = vm.state { return true } else { return false }
                            }())
                        Button("Limpiar", action: vm.reset)
                    }
                }

                Section(header: Text("Resultado")) {
                    content()
                }
            }
            .navigationTitle("Network Details")
        }
    }

    @ViewBuilder
    private func content() -> some View {
        switch vm.state {
        case .idle:
            Text("Introduce una IP y presiona Buscar")
                .foregroundStyle(.secondary)
        case .loading:
            HStack {
                ProgressView()
                Text("Obteniendo detalles...")
            }
        case .success(let d):
            VStack(alignment: .leading, spacing: 6) {
                Text("IP: \(d.ip)")
                Text("ISP: \(d.isp ?? "-")")
                Text("País: \(d.country ?? "-")  Región: \(d.region ?? "-")")
                Text("Ciudad: \(d.city ?? "-")")
                if let lat = d.lat, let lon = d.lon {
                    Text("Lat/Lon: \(lat), \(lon)")
                }
            }
            .padding()
        case .failure(let msg):
            Text("Error: \(msg)")
                .foregroundColor(.red)
        }
    }
}

// Preview
struct NetworkDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        NetworkDetailsView()
    }
}
