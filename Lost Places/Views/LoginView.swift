//
//  LoginView.swift
//  Lost Places
//
//  Created by Frederik Simons on 24.04.25.
//

import SwiftUI
import SwiftData
import Foundation
import FirebaseAuth


struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure: Bool = true
    @State private var showRegistration: Bool = false
    @State private var showResetPassword: Bool = false
    @State private var errorMessage: String?
    @State private var showErrorAlert: Bool = false
    @EnvironmentObject var loginViewModel: LoginViewModel
    
    var body: some View {
        NavigationStack{
            ZStack {
                LinearGradient(colors: [.white, .black], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
                VStack(spacing: 20) {
                    Text("Login")
                        .font(.largeTitle)
                        .bold()
                    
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
                        } else {
                            TextField("Passwort", text: $password)
                        }
                    }
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
                    
                    Button(action: { isSecure.toggle() }) {
                        Text(isSecure ? "Passwort anzeigen" : "Passwort verbergen")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    
                    Button(action: { showResetPassword = true }) {
                        Text("Passwort vergessen?")
                            .font(.caption)
                            .foregroundColor(.white)
                    }
                    .sheet(isPresented: $showResetPassword) {
                        ResetPasswordView(email: $email)
                    }
                    
                    Button(action: { login() }) {
                        Text("Login")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(10)
                    }
                    
                    Button(action: { showRegistration = true }) {
                        Text("Noch keinen Account? Registrieren")
                            .font(.footnote)
                            .foregroundColor(.blue)
                    }
                    .sheet(isPresented: $showRegistration) {
                        RegistrationView()
                    }
                    
                    Divider().padding(.vertical)
                    
                    Button(action: { /* TODO: Google Sign-In */ }) {
                        HStack {
                            Image(systemName: "globe")
                            Text("Mit Google anmelden")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    
                    Button(action: { /* TODO: Facebook Login */ }) {
                        HStack {
                            Image(systemName: "f.square.fill")
                            Text("Mit Facebook anmelden")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.8))
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            
            
            .alert("Fehler", isPresented: $showErrorAlert, actions: {
                Button("OK", role: .cancel) {}
            }, message: {
                Text(errorMessage ?? "Unbekannter Fehler")
            })
        }
        
        
    }
    func login() {
       loginViewModel.loginUser(withEmail: email, password: password)
       
   }
}

#Preview {
    LoginView()
}
