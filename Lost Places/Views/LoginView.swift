//
//  LoginView.swift
//  Lost Places
//
//  Created by Frederik Simons on 24.04.25.
//

import SwiftUI
import SwiftData
import Foundation


struct LoginView: View {
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var isSecure: Bool = true
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.black,.gray], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
        VStack(spacing: 20) {
            Text("Login")
                .font(.largeTitle)
                .bold()
            
            
            TextField("E-Mail", text: $email)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(10)
            
            
            if isSecure {
                SecureField("Passwort", text: $password)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
            } else {
                TextField("Passwort", text: $password)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(10)
            }
            
            
            Button(action: {
                isSecure.toggle()
            }) {
                Text(isSecure ? "Passwort anzeigen" : "Passwort verbergen")
                    .font(.caption)
                    .foregroundColor(.white)
            }
            
            
            Button(action: {
                resetPassword()
            }) {
                Text("Passwort vergessen?")
                    .font(.caption)
                    .foregroundColor(.white)
            }
            
            
            Button(action: {
                login()
            }) {
                Text("Login")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            
            
            Button(action: {
                register()
            }) {
                Text("Noch keinen Account? Registrieren")
                    .font(.footnote)
                    .foregroundColor(.blue)
            }
            
            Divider().padding(.vertical)
            
            
            Button(action: {
                loginWithGoogle()
            }) {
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
            
            
            Button(action: {
                loginWithFacebook()
            }) {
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
    }

    

    func login() {
        print("Login mit: \(email), \(password)")
    }

    func register() {
        print("Registrierung starten")
       
    }

    func resetPassword() {
        print("Passwort zurücksetzen für: \(email)")
        
    }

    func loginWithGoogle() {
        print("Google Login starten")
        
    }

    func loginWithFacebook() {
        print("Facebook Login starten")
        
    }
}

#Preview {
    LoginView()
}
