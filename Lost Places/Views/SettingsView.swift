//
//  SettingsView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import FirebaseAuth

struct SettingsView: View {
    @State private var showLogin = false
    @State private var showEditProfile = false
    @State private var logoutError: String?
    @State private var showErrorAlert = false
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.black, .gray], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            NavigationStack {
                Form {
                    Section(header: Text("Account")) {
                        Button(action: { showEditProfile = true }) {
                            Label("Profil bearbeiten", systemImage: "person.crop.circle")
                        }
                        
                        Button(role: .destructive, action: logout) {
                            Label("Logout", systemImage: "arrowshape.turn.up.left")
                        }
                    }
                }
                .navigationTitle("Einstellungen")
                .fullScreenCover(isPresented: $showLogin) {
                    LoginView()
                }
                .sheet(isPresented: $showEditProfile) {
                    EditProfileView()
                }
                .alert("Fehler beim Logout", isPresented: $showErrorAlert) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text(logoutError ?? "Unbekannter Fehler")
                }
            }
        }
    }
    
    private func logout() {
        do {
            try Auth.auth().signOut()
            showLogin = true
        } catch {
            logoutError = error.localizedDescription
            showErrorAlert = true
        }
    }
}
#Preview {
    SettingsView()
}
