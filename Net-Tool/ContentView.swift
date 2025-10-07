//
// ContentView_refactored.swift
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            List {
                NavigationLink("Ping", destination: PingView())
                NavigationLink("Traceroute", destination: TracerouteView())
                NavigationLink("Port Check", destination: PortCheckView())
                NavigationLink("Whois", destination: WhoisView())
                NavigationLink("Network Details", destination: NetworkDetailsView())
            }
            .navigationTitle("Net Tools")
            Text("Selecciona una herramienta").foregroundStyle(.secondary)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
