//
//  LoginViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 02.05.25.
//

import Foundation
import FirebaseAuth
import Firebase
import FirebaseFirestore

@MainActor
class LoginViewModel: ObservableObject {
    @Published var user: FirestoreUser?
    @Published var errorMessage: String?
    @Published var isUsernameAvailable: Bool?
    @Published var isLoggedIn: Bool = false
    
    private let auth = Auth.auth()
    private let firestore = Firestore.firestore()
    
    var isUserLoggedIn: Bool {
        self.user != nil
    }
    
    init() {
        self.checkLoginState()
    }
    
    // Anonyme Anmeldung entfernt / auskommentiert
    
    //    func loginAnonymously() {
    //        Task {
    //            do {
    //                let result = try await auth.signInAnonymously()
    //                self.createFirestoreUser(username: "anonym", userId: result.user.uid, email: "anonym")
    //            } catch {
    //                errorMessage = "Anmeldung fehlgeschlagen: \(error.localizedDescription)"
    //                print(error)
    //            }
    //        }
    //    }
    
    func checkUsernameAvailability(_ username: String) async {
        do {
            let querySnapshot = try await firestore.collection("users")
                .whereField("username", isEqualTo: username.lowercased())
                .getDocuments()
            
            DispatchQueue.main.async {
                
                self.isUsernameAvailable = querySnapshot.documents.isEmpty
            }
        } catch {
            DispatchQueue.main.async {
                self.errorMessage = "Fehler bei der Prüfung des Benutzernamens: \(error.localizedDescription)"
                self.isUsernameAvailable = nil
            }
        }
    }
    
    func registerUser(withEmail email: String, username: String, password: String, passwordValidation: String) {
        guard email.contains("@") else {
            self.errorMessage = "Email-Adresse ungültig"
            return
        }
        
        Task {
            do {
                let result = try await auth.createUser(withEmail: email, password: password)
                let firebaseAuthUserId = result.user.uid
                self.createFirestoreUser(username: username, userId: firebaseAuthUserId, email: email)
            } catch {
                errorMessage = "Account konnte nicht angelegt werden: \(error.localizedDescription)"
                print(error)
            }
        }
    }
    
    func loginUser(withEmail email: String, password: String) {
        Task {
            do {
                let result = try await auth.signIn(withEmail: email, password: password)
                let authUserId = result.user.uid
                print("Login erfolgreich:\(authUserId)")
                self.readUser(userId: authUserId)
                self.isLoggedIn = true
            } catch {
                errorMessage = "Login fehlgeschlagen: \(error.localizedDescription)"
                print(error)
                self.isLoggedIn = false
            }
        }
    }
    
    func logout() {
        do {
            try auth.signOut()
            self.user = nil
        } catch {
            errorMessage = "Abmelden fehlgeschlagen: \(error.localizedDescription)"
            print(error)
        }
    }
    
    private func readUser(userId: String) {
        Task {
            do {
                let document = try await self.firestore.collection("users").document(userId).getDocument()
                self.user = try document.data(as: FirestoreUser.self)
                print(user)
            } catch {
                errorMessage = "Benutzer lesen: \(error.localizedDescription)"
                print(error)
            }
        }
    }
    
    private func createFirestoreUser(username: String, userId: String, email: String) {
        let newUser = FirestoreUser(
            userId: userId,
            email: email,
            username: username.lowercased(),
            registrationDate: Date(),
            shouldReceiveNewsletter: false
        )
        
        do {
            try self.firestore.collection("users").document(userId).setData(from: newUser)
            self.user = newUser
        } catch {
            self.errorMessage = "Nutzer konnte nicht erstellt werden: \(error.localizedDescription)"
            print(error)
        }
    }
    
    private func checkLoginState() {
        if let currentUser = self.auth.currentUser {
            self.readUser(userId: currentUser.uid)
        }
    }
    
    func updateLostPlacese(lostPlace: LostPlaces){
        guard let updateUserId = user?.userId else { return }
        
        let newData = [
            "lostPlaces": FieldValue.arrayUnion([
                [
                    "id": lostPlace.id,
                    "name": lostPlace.name,
                    "description": lostPlace.description,
                    "latitude": lostPlace.latitude,
                    "longitude": lostPlace.longitude,
                    "userImages": lostPlace.userImages,
                ]
            ])
        ]
        Task {
            do{
                try await self.firestore
                    .collection("users")
                    .document(updateUserId)
                    .updateData(newData)
                readUser(userId: updateUserId)
            } catch {
                print("update failed: \(error)")
            }
        }
        
    }
    func userImageUpdate(lostPlace: LostPlaces, image: String?){
        guard let updateUserId = user?.userId, let image = image else  { return }
        
        let newDatas: [String: Any] = [
            "lostPlaces": FieldValue.arrayUnion([
                [
                    "id": lostPlace.id,
                    "name": lostPlace.name,
                    "description": lostPlace.description,
                    "latitude": lostPlace.latitude,
                    "longitude": lostPlace.longitude,
                    "userImages": lostPlace.userImages
                    
                ]
            ])
        ]
        
        
        Task {
            do {
                try await self.firestore
                    .collection("users")
                    .document(updateUserId)
                  //  .whereField("id", isIn: <#T##[Any]#>)
            } catch {
                print("Update failed: \(error)")
            }
        }
    }
}
