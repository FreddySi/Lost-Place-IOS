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
      // Hintergrund mit Farbverlauf
      LinearGradient(colors: [.white, .black], startPoint: .topLeading, endPoint: .bottomTrailing)
        .ignoresSafeArea()

      // Liste der Lost Places des angemeldeten Benutzers
      List(loginViewModel.user?.lostPlaces ?? []) { place in
        NavigationLink(value: place) {
          HStack {
            // Bild des Lost Place laden
            AsyncImage(url: URL(string: place.userImages.first ?? "")) { phase in
              switch phase {
              case .empty:
                // Platzhalter, während das Bild geladen wird
                ProgressView()
                  .frame(width: 80, height: 80)
              case .success(let image):
                // Bild erfolgreich geladen
                image
                  .resizable()
                  .scaledToFill()
                  .frame(width: 80, height: 80)
                  .clipped()
                  .clipShape(RoundedRectangle(cornerRadius: 8))
              case .failure(_):
                // Fehler beim Laden des Bildes – Fallback anzeigen
                Image(systemName: "photo")
                  .resizable()
                  .scaledToFit()
                  .frame(width: 80, height: 80)
                  .foregroundColor(.gray)
              @unknown default:
                // Unbekannter Fall – nichts anzeigen
                EmptyView()
              }
            }

            // Textinformationen zum Lost Place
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
        // Detailansicht des Lost Place
        LostPlaceDetailView(place: place)
      }
      .padding()

      /*
      // Transparente Navigationsleiste (optional)
      .onAppear {
        let navBarAppearance = UINavigationBarAppearance()
        navBarAppearance.configureWithTransparentBackground()
        navBarAppearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        navBarAppearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        UINavigationBar.appearance().standardAppearance = navBarAppearance
        UINavigationBar.appearance().scrollEdgeAppearance = navBarAppearance
      }
      */
    }
  }
}

//#Preview {
//LostPlaceListView()
//        .environmentObject(LostPlacesViewModel())
//}
