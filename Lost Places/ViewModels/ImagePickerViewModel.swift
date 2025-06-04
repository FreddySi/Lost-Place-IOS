//
//  ImagePickerViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 09.05.25.
//
import FirebaseAuth
import FirebaseFirestore
import Foundation
import PhotosUI
import SwiftUI

@MainActor
class ImagePickerViewModel: ObservableObject {
    
    @Published var photoPickerItem: PhotosPickerItem?
    @Published var errorMessage: String?
   // @Published var uploadedImageUrl: URL?
    
    private let imgurRepository = ImgurAPIRepository()
    private let auth = Auth.auth()
    private let firestore = Firestore.firestore()
    
    func uploadImage(lostPlace: LostPlaces) {
        
        Task {
            do {
                guard let imageData = try await self.photoPickerItem?.loadTransferable(type: Data.self) else {
                    self.errorMessage = "Bild daten konnten nicht gelesen werden"
                    return
                }
                
                print(imageData.count)
                
                let response = try await self.imgurRepository.uploadImage(imageData)
                
                let uploadedImageUrl = response.data.link
                print(uploadedImageUrl)
                try await self.updateLostPlacese(lostPlace: lostPlace, imageurl: uploadedImageUrl.absoluteString)
                
            } catch {
                self.errorMessage = "Bildupload fehlgeschalgen"
                print(error)
            }
        }
    }
     func updateLostPlacese(lostPlace: LostPlaces, imageurl : String) async throws {
        guard let userId = self.auth.currentUser?.uid else { return }
        
        let newData = [
            "lostPlaces": FieldValue.arrayUnion([
                [
                    "id": lostPlace.id,
                    "name": lostPlace.name,
                    "description": lostPlace.description,
                    "latitude": lostPlace.latitude,
                    "longitude": lostPlace.longitude,
                    "userImages": [imageurl],
                ]
            ])
        ]
        
        
        try await self.firestore
            .collection("users")
            .document(userId)
            .updateData(newData)

        
    }
}
