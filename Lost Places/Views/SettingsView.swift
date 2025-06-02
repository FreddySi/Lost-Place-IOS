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
    @EnvironmentObject var loginViewModel: LoginViewModel
    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, .black], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
        //    NavigationStack {
                Form {
                    Section(header: Text("Account")) {
                        Button(action: { showEditProfile = true }) {
                            Label("Profil bearbeiten", systemImage: "person.crop.circle")
                        }
                        
                        Button(role: .destructive, action: loginViewModel.logout) {
                            Label("Logout", systemImage: "arrowshape.turn.up.left")
                        }
                    }
                }
                .formStyle(.columns)
                .navigationTitle("Einstellungen")
//                .fullScreenCover(isPresented: $showLogin) {
//                    LoginView()
//                }
                .sheet(isPresented: $showEditProfile) {
                    EditProfileView()
                        .presentationDragIndicator(.visible)
                }
                .alert("Fehler beim Logout", isPresented: $showErrorAlert) {
                    Button("OK", role: .cancel) {}
                } message: {
                    Text(logoutError ?? "Unbekannter Fehler")
                }
           // }
         //   .padding()
            Spacer()
        }
    }
    
    
}
#Preview {
    SettingsView()
}
