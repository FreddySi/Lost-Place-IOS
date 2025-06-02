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
    @EnvironmentObject var loginViewModel: LoginViewModel
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, .black], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            
            List(loginViewModel.user?.lostPlaces ?? []) { place in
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
                        .padding()
                    }
                }
            }
            .listStyle(.plain)
            .navigationDestination(for: LostPlaces.self) { place in
                LostPlaceDetailView(place: place)
            }
            
            .padding()
//            .onAppear {
//                let navBarAppearance = UINavigationBarAppearance()
//                navBarAppearance.configureWithTransparentBackground()
//                navBarAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
//                navBarAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
//                UINavigationBar.appearance().standardAppearance = navBarAppearance
//                UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
//            }
        }
    }
}
//#Preview {
//LostPlaceListView()
//        .environmentObject(LostPlacesViewModel())
//}
