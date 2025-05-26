//
//  LostPlacesListView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI
import PhotosUI
import UIKit

struct LostPlaceListView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    
    var body: some View {
//        ZStack {
//            LinearGradient(colors: [.black, .gray], startPoint: .topLeading, endPoint: .bottomTrailing)
//                .ignoresSafeArea()
            VStack{
                NavigationStack{
                    List(viewModel.places) { place in
                        NavigationLink(value: place) {
                            HStack {
                                AsyncImage(url: URL(string: place.userImages.first ?? "")
                                           //,content: {image in
                                   // image
                                      //  .resizable()
                                       // .scaledToFill()
                                       // .frame(width: 80, height: 80)
                                        //.clipShape(RoundedRectangle(cornerRadius: 8))
                                )
                                   
                                VStack(alignment: .leading) {
                                    Text(place.name)
                                        .font(.headline)
                                    Text(place.description)
                                        .font(.subheadline)
                                        .lineLimit(2)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .navigationDestination(for: LostPlace.self) { place in
                        LostPlaceDetailView(place: place)
                    }
                }
                .padding()
            }
//        }
    }
}
#Preview {
LostPlaceListView()
        .environmentObject(LostPlacesViewModel())
}
