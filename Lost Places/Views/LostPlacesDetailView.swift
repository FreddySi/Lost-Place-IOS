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
               AsyncImage(url: URL(string: place.userImages.first ?? ""))
                //{ image in
//                    image
                        //.resizable()
                   // .scaledToFit()
               // }
                PhotosPicker( selection: $imagePickerViewModel.photoPickerItem, label:{ Image(systemName: "plus.rectangle.fill")})
                    .tint(.black)
                
                if imagePickerViewModel.photoPickerItem != nil {
                    Button("Bild Hochladen") {
                        imagePickerViewModel.uploadImage()
                        //To do firebase upload image url
                    }
                    .tint(.blue)
                }
                HStack {
                    Text(place.name)
                        .font(.largeTitle.bold())
                    Spacer()
                    Button {
                        viewModel.toggleFavorite(place)
                    } label: {
                        Image(systemName: viewModel.favorites.contains(UUID(uuidString: place.id) ?? UUID()) ? "star.fill" : "star")
                            .font(.title2)
                    }
                }
                Text(place.description)
                    .font(.body)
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
