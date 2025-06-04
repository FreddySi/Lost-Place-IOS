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
    @State private var showMap = false
    @State private var logoutError: String?
    @State private var showErrorAlert = false
    @EnvironmentObject var loginViewModel: LoginViewModel

    var body: some View {
        ZStack {
            // Hintergrund über gesamte View
            LinearGradient(colors: [.white, .black],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea() // <- sichert vollständige Hintergrundabdeckung

            VStack(spacing: 24) {
                // Account Section
                Text("Account")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)

                // Profil bearbeiten
                Button {
                    showEditProfile = true
                } label: {
                    HStack {
                        Image(systemName: "person.crop.circle")
                        Text("Profil bearbeiten")
                            .fontWeight(.semibold)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.gray.opacity(0.75))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                }

                // Logout
                Button {
                    loginViewModel.logout()
                    showLogin = true
                } label: {
                    HStack {
                        Image(systemName: "arrowshape.turn.up.left")
                        Text("Logout")
                            .fontWeight(.semibold)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red.opacity(0.75))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                }

                // Karte Section
                Text("Karte mit Bereits bekannten Orten")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, alignment: .leading)

                Button {
                    showMap = true
                } label: {
                    HStack {
                        Image(systemName: "map.fill")
                        Text("Karte anzeigen")
                            .fontWeight(.semibold)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue.opacity(0.75))
                    .foregroundColor(.white)
                    .cornerRadius(12)
                    .shadow(radius: 5)
                }

                Spacer() // <- WICHTIG: innerhalb der VStack, nicht außerhalb
            }
            .padding()
        }
        .sheet(isPresented: $showEditProfile) {
            EditProfileView()
                .environmentObject(loginViewModel)
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showMap) {
            WebView(url: URL(string: "https://www.google.com/maps/d/embed?mid=1KXTUJktahOZR4QCu-m4xXsDo1rffjvlI&ehbc=2E312F")!)
                .ignoresSafeArea()
        }
        .alert("Fehler beim Logout", isPresented: $showErrorAlert) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(logoutError ?? "Unbekannter Fehler")
        }
        .fullScreenCover(isPresented: $showLogin) {
            LoginView()
                .environmentObject(loginViewModel)
        }
    }
}

#Preview {
    SettingsView()
}
