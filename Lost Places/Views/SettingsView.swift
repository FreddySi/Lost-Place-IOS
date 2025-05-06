//
//  SettingsView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import FirebaseAuth

struct SettingsView: View {
    @AppStorage("mapType") private var mapType = 0
    private let types = ["Standard", "Satellite", "Hybrid"]
    @State private var showLogin = false
    @State private var logoutError: String?
    @State private var showErrorAlert = false
    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Karten-Einstellungen")) {
                    Picker("Kartentyp", selection: $mapType) { ForEach(0..<types.count, id: \.self) { Text(types[$0]) } }
                }
                Section(header: Text("Account")) {
                    Button(role: .destructive, action: logout) { Label("Logout", systemImage: "arrowshape.turn.up.left") }
                }
            }
            .navigationTitle("Einstellungen")
            .fullScreenCover(isPresented: $showLogin) { LoginView() }
            .alert("Fehler beim Logout", isPresented: $showErrorAlert) { Button("OK", role: .cancel) {} } message: { Text(logoutError ?? "Unbekannter Fehler") }
        }
    }
    private func logout() {
        do { try Auth.auth().signOut(); showLogin = true } catch { logoutError = error.localizedDescription; showErrorAlert = true }
    }
}

#Preview {
    SettingsView()
}
#Preview {
    MapOverviewView().environmentObject(LostPlacesViewModel())
}
