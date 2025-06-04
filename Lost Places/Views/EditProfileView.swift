//
//  EditProfileView.swift
//  Lost Places
//
//  Created by Frederik Simons on 22.05.25.
//

import SwiftUI
import Firebase
import FirebaseStorage
import PhotosUI

struct EditProfileView: View {
    @EnvironmentObject var loginViewModel: LoginViewModel
    @Environment(\.dismiss) var dismiss
    
    @State private var username: String = ""
    @State private var newPassword: String = ""
    @State private var profileImage: UIImage?
    @State private var photoPickerItem: PhotosPickerItem?
    
    var body: some View {
        
        ZStack {
            
            LinearGradient(colors: [.white, .black],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
            .ignoresSafeArea()
            
            NavigationStack {
                Form {
                    Section(header: Text("Benutzerinformationen")) {
                        TextField("Benutzername", text: $username)
                    }
                    
                    Section(header: Text("Profilbild")) {
                        HStack {
                            if let image = profileImage {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipShape(Circle())
                            } else {
                                Circle()
                                    .fill(Color.gray.opacity(0.4))
                                    .frame(width: 60, height: 60)
                                    .overlay(Text("Kein Bild"))
                            }
                            
                            PhotosPicker("Bild auswählen", selection: $photoPickerItem, matching: .images)
                                .onChange(of: photoPickerItem) { _ in
                                    loadImage()
                                }
                        }
                    }
                    
                    Section(header: Text("Passwort ändern")) {
                        SecureField("Neues Passwort", text: $newPassword)
                    }
                    
                    Button("Speichern") {
                        saveChanges()
                    }
                    .tint(.black)
                }
                .navigationTitle("Profil bearbeiten")
                .onAppear {
                    if let user = loginViewModel.user {
                        self.username = user.username
                    }
                }
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("Abbrechen") { dismiss() }
                            .tint(.black)
                    }
                }
            }
        }
    }
    
    private func loadImage() {
        Task {
            guard let item = photoPickerItem,
                  let data = try? await item.loadTransferable(type: Data.self),
                  let uiImage = UIImage(data: data) else { return }
            profileImage = uiImage
        }
    }
    
    private func saveChanges() {
        guard let userId = loginViewModel.user?.userId else { return }
        
        
        if let image = profileImage,
           let imageData = image.jpegData(compressionQuality: 0.8) {
            let storageRef = Storage.storage().reference().child("profileImages/\(userId).jpg")
            storageRef.putData(imageData, metadata: nil) { metadata, error in
                if let error = error {
                    print("Fehler beim Hochladen des Profilbilds: \(error.localizedDescription)")
                } else {
                    print("Profilbild erfolgreich hochgeladen")
                }
            }
        }
        
        
    }
}

#Preview {
    EditProfileView()
}
