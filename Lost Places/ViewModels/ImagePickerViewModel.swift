//
//  ImagePickerViewModel.swift
//  Lost Places
//
//  Created by Frederik Simons on 09.05.25.
//

import Foundation
import PhotosUI
import SwiftUI

@MainActor
class ImagePickerViewModel: ObservableObject {

    @Published var photoPickerItem: PhotosPickerItem?
    @Published var errorMessage: String?
    @Published var uploadedImageUrl: URL?

    private let imgurRepository = ImgurAPIRepository()

    func uploadImage() {
        
        Task {
            do {
                guard let imageData = try await self.photoPickerItem?.loadTransferable(type: Data.self) else {
                    self.errorMessage = "Bild daten konnten nicht gelesen werden"
                    return
                }

                print(imageData.count)

                let response = try await self.imgurRepository.uploadImage(imageData)

                self.uploadedImageUrl = response.data.link
                print(uploadedImageUrl)
            } catch {
                self.errorMessage = "Bildupload fehlgeschalgen"
                print(error)
            }
        }
    }

}
