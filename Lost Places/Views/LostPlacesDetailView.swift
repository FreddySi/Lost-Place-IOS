//
//  LostPlacesDetailView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import PhotosUI

struct LostPlaceDetailView: View {
  @EnvironmentObject var viewModel: LostPlacesViewModel
  @EnvironmentObject var imagePickerViewModel: ImagePickerViewModel
  let place: LostPlaces

  var body: some View {
    ScrollView {
      VStack(alignment: .leading, spacing: 16) {
        
        // Bild anzeigen
        AsyncImage(url: URL(string: place.userImages.first ?? "")) { phase in
          switch phase {
          case .empty:
            ProgressView()
              .frame(width: 150, height: 200)
          case .success(let image):
            image
              .resizable()
              .scaledToFill()
              .frame(width: 150, height: 200)
              .clipped()
          case .failure(_):
            Image(systemName: "photo")
              .resizable()
              .scaledToFit()
              .frame(width: 150, height: 200)
              .foregroundColor(.gray)
          @unknown default:
            EmptyView()
          }
        }
        .clipShape(RoundedRectangle(cornerRadius: 12))

        // Bild hinzufügen
        PhotosPicker(selection: $imagePickerViewModel.photoPickerItem) {
          Image(systemName: "plus.rectangle.fill")
        }
        .tint(.black)

        if imagePickerViewModel.photoPickerItem != nil {
          Button("Bild Hochladen") {
            imagePickerViewModel.uploadImage(lostPlace: place)
          }
          .tint(.blue)
        }

        // Titel und Favoriten-Button
        HStack {
          Text(place.name)
            .font(.largeTitle.bold())
          Spacer()
          Button {
            viewModel.toggleFavorite(place)
          } label: {
            let isFav = UUID(uuidString: place.id).map { viewModel.favorites.contains($0) } ?? false
            Image(systemName: isFav ? "star.fill" : "star")
              .font(.title2)
          }
        }

        // Beschreibung
        Text(place.description)
          .font(.body)

        // Karte
        MapView()
          .frame(height: 200)
          .clipShape(RoundedRectangle(cornerRadius: 12))
      }
      .padding()
    }
  }
}
//#Preview {
//    LostPlaceDetailView(, place: <#LostPlace#>)
//}
