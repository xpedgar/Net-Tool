//
// PortCheckView.swift
//

import SwiftUI

struct PortCheckView: View {
    @StateObject private var vm = PortCheckViewModel()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Configuración")) {
                    TextField("Host o IP", text: $vm.host)
                        .textContentType(.URL)
                        .keyboardType(.URL)
                    Stepper("Puerto: \(vm.port)", value: $vm.port, in: 1...65535)
                }
                Section {
                    HStack {
                        Button("Verificar", action: vm.run).disabled(vm.state == .loading)
                        Button("Limpiar", action: vm.reset)
                    }
                }
                Section(header: Text("Resultado")) {
                    content()
                }
            }
            .navigationTitle("Port Check")
        }
    }

    @ViewBuilder
    private func content() -> some View {
        switch vm.state {
        case .idle:
            Text("Configura host y puerto y presiona Verificar").foregroundStyle(.secondary)
        case .loading:
            HStack { ProgressView(); Text("Verificando puerto...") }
        case .success(let res):
            VStack(alignment: .leading) {
                Text("Host: \(res.host):\(res.port)")
                Text("Abierto: \(res.isOpen ? \"Sí\" : \"No\")")
                if let b = res.banner { Text("Banner: \(b)").font(.caption) }
            }
        case .failure(let msg):
            Text("Error: \(msg)").foregroundColor(.red)
        }
    }
}
