//
//  AddFavoritePlaceView.swift
//  Lost Places
//
//  Created by Frederik Simons on 05.05.25.
//

import SwiftUI

struct AddFavoritePlaceView: View {
    @EnvironmentObject var viewModel: LostPlacesViewModel
    @Environment(\.presentationMode) var presentationMode
    @EnvironmentObject var loginViewModel: LoginViewModel
    
    @State private var name = ""
    @State private var street = ""
    @State private var houseNumber = ""
    @State private var postalCode = ""
    @State private var city = ""
    @State private var showErrorAlert = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Ort Details")) {
                    TextField("Name", text: $name)
                    TextField("Straße", text: $street)
                    TextField("Hausnummer", text: $houseNumber)
                    TextField("PLZ", text: $postalCode)
                        .keyboardType(.numberPad)
                    TextField("Ort", text: $city)
                }
            }
            .navigationTitle("Neuer Favorit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Speichern") {
                        
                        guard !name.isEmpty,
                              !street.isEmpty,
                              !postalCode.isEmpty,
                              !city.isEmpty else {
                            errorMessage = "Bitte alle Felder ausfüllen"
                            showErrorAlert = true
                            return
                        }
                        
                        viewModel.addFavoritePlace(
                            name: name,
                            street: street,
                            houseNumber: houseNumber,
                            postalCode: postalCode,
                            city: city
                        )
                        let lostPlace: LostPlaces = LostPlaces( name: name, description: "Adresse: \(street) \(houseNumber), \(postalCode) \(city)", latitude: 0.0, longitude: 0.0)
                        loginViewModel.updateLostPlacese(lostPlace: lostPlace )
                        presentationMode.wrappedValue.dismiss()
                    }
                    .tint(.black)
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("Abbrechen") {
                        presentationMode.wrappedValue.dismiss()
                    }
                    .tint(.black)
                }
            }
            .alert("Fehler", isPresented: $showErrorAlert) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage ?? "Unbekannter Fehler")
            }
        }
    }
}

#Preview {
    AddFavoritePlaceView()
}
