//
// PingView.swift
// Vista refactorizada que usa PingViewModel
//

import SwiftUI

struct PingView: View {
    @StateObject private var vm = PingViewModel()

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                Form {
                    Section(header: Text("Configuración")) {
                        TextField("Host o IP", text: $vm.host)
                            .textContentType(.URL)
                            .keyboardType(.URL)
                            .disableAutocorrection(true)
                        Stepper("Intentos: \(vm.attempts)", value: $vm.attempts, in: 1...20)
                    }

                    Section {
                        HStack {
                            Button(action: {
                                vm.runPing()
                            }) {
                                Label("Pingar", systemImage: "paperplane")
                            }
                            .disabled(vm.state == .loading)

                            Button(action: {
                                vm.reset()
                            }) {
                                Label("Limpiar", systemImage: "trash")
                            }
                        }
                    }

                    Section(header: Text("Resultado")) {
                        contentView()
                    }
                }
            }
            .navigationTitle("Ping")
        }
    }

    @ViewBuilder
    private func contentView() -> some View {
        switch vm.state {
        case .idle:
            Text("Introduce un host y presiona 'Pingar'").foregroundStyle(.secondary)
        case .loading:
            HStack {
                ProgressView()
                Text("Pingeando...")
            }
        case .success(let stats):
            VStack(alignment: .leading, spacing: 8) {
                Text("Host: \(stats.host)")
                Text("Transmitidos: \(stats.transmitted)  Recibidos: \(stats.received)  Pérdida: \(String(format: \"%.1f%%\", stats.lossPercent))")
                if let min = stats.minMs, let max = stats.maxMs, let avg = stats.avgMs {
                    Text("RTT ms — min: \(String(format: \"%.2f\", min)), avg: \(String(format: \"%.2f\", avg)), max: \(String(format: \"%.2f\", max))")
                }
                if !stats.timesMs.isEmpty {
                    Text("Tiempos (ms): \(stats.timesMs.map { String(format: \"%.2f\", $0) }.joined(separator: \", \"))")
                        .font(.caption)
                        .lineLimit(3)
                }
            }
        case .failure(let msg):
            Text("Error: \(msg)").foregroundColor(.red)
        }
    }
}

struct PingView_Previews: PreviewProvider {
    static var previews: some View {
        PingView()
    }
}
