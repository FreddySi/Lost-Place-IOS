//
//  RegisterView.swift
//  Lost Places
//
//  Created by Frederik Simons on 02.05.25.
//

import SwiftUI
import FirebaseAuth

struct RegistrationView: View {
    @Environment(\.presentationMode) private var presentationMode
    @EnvironmentObject private var loginViewModel: LoginViewModel
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isSecure: Bool = true
    @State private var errorMessage: String?
    @State private var showErrorAlert: Bool = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Registrieren")
                    .font(.largeTitle).bold()
                
                TextField("E-Mail", text: $email)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                
                Group {
                    if isSecure {
                        SecureField("Passwort", text: $password)
                        SecureField("Passwort bestätigen", text: $confirmPassword)
                    } else {
                        TextField("Passwort", text: $password)
                        TextField("Passwort bestätigen", text: $confirmPassword)
                    }
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(10)
                
                Button(action: { isSecure.toggle() }) {
                    Text(isSecure ? "Passwort anzeigen" : "Passwort verbergen")
                        .font(.caption)
                        .foregroundColor(.blue)
                }
                
                Button(action: { loginViewModel.registerUser(withEmail: email, username: "", password: password, passwordValidation: confirmPassword) }) {
                    Text("Registrieren")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                
                Spacer()
            }
            .padding()
            .navigationTitle("Registrieren")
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
    
   
}

#Preview {
    RegistrationView()
        .environmentObject(LoginViewModel())
}
