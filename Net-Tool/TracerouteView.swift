//
// TracerouteView.swift
//

import SwiftUI

struct TracerouteView: View {
    @StateObject private var vm = TracerouteViewModel()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Destino")) {
                    TextField("Host o IP", text: $vm.host)
                }
                Section {
                    HStack {
                        Button("Traceroute", action: vm.runTraceroute).disabled(vm.state == .loading)
                        Button("Limpiar", action: vm.reset)
                    }
                }
                Section(header: Text("Resultado")) {
                    content()
                }
            }
            .navigationTitle("Traceroute")
        }
    }

    @ViewBuilder
    private func content() -> some View {
        switch vm.state {
        case .idle:
            Text("Introduce un host y presiona 'Traceroute'").foregroundStyle(.secondary)
        case .loading:
            HStack { ProgressView(); Text("Ejecutando traceroute...") }
        case .success(let res):
            List(res.hops, id: \.hop) { hop in
                VStack(alignment: .leading) {
                    Text("#\(hop.hop) \(hop.hostname ?? hop.ip ?? "-")")
                    if let rtt = hop.rttMs {
                        Text("RTT: \(String(format: \"%.2f ms\", rtt))").font(.caption)
                    }
                }
            }
        case .failure(let msg):
            Text("Error: \(msg)").foregroundColor(.red)
        }
    }
}
