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
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var confirmPassword: String = ""
    @State private var isSecure: Bool = true
    @State private var errorMessage: String?
    @State private var showErrorAlert: Bool = false
    
    @State private var isCheckingUsername = false
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.black, .gray], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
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
                    
                    HStack {
                        TextField("Benutzername", text: $username)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()
                            .padding()
                            .background(Color(.secondarySystemBackground))
                            .cornerRadius(10)
                        
                        Button {
                            Task {
                                isCheckingUsername = true
                                await loginViewModel.checkUsernameAvailability(username)
                                isCheckingUsername = false
                            }
                        } label: {
                            if isCheckingUsername {
                                ProgressView()
                                    .padding(.horizontal)
                            } else {
                                Text("Prüfen")
                                    .foregroundColor(.blue)
                                    .padding(.horizontal)
                            }
                        }
                        .disabled(username.isEmpty || isCheckingUsername)
                    }
                    
                    if let available = loginViewModel.isUsernameAvailable {
                        Text(available ? "Benutzername ist verfügbar ✅" : "Benutzername ist bereits vergeben ❌")
                            .foregroundColor(available ? .green : .red)
                            .font(.caption)
                            .padding(.horizontal)
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    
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
                    
                    Button(action: {
                        
                        if loginViewModel.isUsernameAvailable == true {
                            loginViewModel.registerUser(
                                withEmail: email,
                                username: username,
                                password: password,
                                passwordValidation: confirmPassword
                            )
                        } else {
                            errorMessage = "Bitte überprüfe zuerst den Benutzernamen."
                            showErrorAlert = true
                        }
                    }) {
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
}


#Preview {
    RegistrationView()
        .environmentObject(LoginViewModel())
}
