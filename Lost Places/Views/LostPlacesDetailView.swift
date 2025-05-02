//
//  LostPlacesDetailView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI

struct LostPlaceDetailView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    let place: LostPlace
    
    var body: some View {
        ScrollView {
            Image(place.imageName)
                .resizable()
                .scaledToFit()
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text(place.name)
                        .font(.largeTitle.bold())
                    Spacer()
                    Button {
                        viewModel.toggleFavorite(place)
                    } label: {
                        Image(systemName: viewModel.favorites.contains(place.id) ? "star.fill" : "star")
                            .font(.title2)
                    }
                }
                Text(place.description)
                    .font(.body)
                MapView(coordinate: place.locationCoordinate)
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
