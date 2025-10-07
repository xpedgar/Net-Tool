//
// WhoisView.swift
//

import SwiftUI

struct WhoisView: View {
    @StateObject private var vm = WhoisViewModel()

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Consulta")) {
                    TextField("Dominio o IP", text: $vm.query)
                }
                Section {
                    HStack {
                        Button("Consultar", action: vm.run).disabled(vm.state == .loading)
                        Button("Limpiar", action: vm.reset)
                    }
                }
                Section(header: Text("Resultado")) {
                    content()
                }
            }
            .navigationTitle("Whois")
        }
    }

    @ViewBuilder
    private func content() -> some View {
        switch vm.state {
        case .idle:
            Text("Introduce dominio o IP y presiona Consultar").foregroundStyle(.secondary)
        case .loading:
            HStack { ProgressView(); Text("Consultando WhoIs...") }
        case .success(let res):
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Registrar: \(res.registrar ?? \"-\")")
                    Text("Creación: \(res.creationDate ?? \"-\")")
                    Text("Expira: \(res.expirationDate ?? \"-\")")
                    if let ns = res.nameServers { Text("NameServers: \(ns.joined(separator: \", \"))") }
                    if let raw = res.raw {
                        Divider()
                        Text(raw).font(.caption).textSelection(.enabled)
                    }
                }.padding()
            }
        case .failure(let msg):
            Text("Error: \(msg)").foregroundColor(.red)
        }
    }
}
