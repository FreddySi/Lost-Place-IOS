//
//  ResetPasswordView.swift
//  Lost Places
//
//  Created by Frederik Simons on 05.05.25.
//

import SwiftUI
import FirebaseAuth

struct ResetPasswordView: View {
    @Environment(\.presentationMode) private var presentationMode
    @Binding var email: String
    @State private var newEmail: String = ""
    @State private var errorMessage: String?
    @State private var showErrorAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Passwort zurücksetzen")
                    .font(.largeTitle).bold()
                
                TextField("E-Mail für Rücksetzung", text: $newEmail)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                
                Button("Senden") {
                    resetPassword(email: newEmail)
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.orange)
                .foregroundColor(.white)
                .cornerRadius(10)
                
                Spacer()
            }
            .padding()
            .navigationTitle("Passwort zurücksetzen")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
            .alert("Fehler", isPresented: $showErrorAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage ?? "Unbekannter Fehler")
            }
        }
    }
    
    private func resetPassword(email: String) {
        Auth.auth().sendPasswordReset(withEmail: email) { error in
            if let error = error {
                errorMessage = error.localizedDescription
                showErrorAlert = true
            } else {
                print("Reset-Mail gesendet an: \(email)")
                presentationMode.wrappedValue.dismiss()
            }
        }
    }
}

#Preview {
    LoginView()
}

