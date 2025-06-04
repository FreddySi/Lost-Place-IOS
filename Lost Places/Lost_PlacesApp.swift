//
//  Lost_PlacesApp.swift
//  Lost Places
//
//  Created by Frederik Simons on 24.04.25.
//

import SwiftUI
import FirebaseCore

@main
struct Lost_PlacesApp: App {
    init() {
        FirebaseConfiguration.shared.setLoggerLevel(.min)
        FirebaseApp.configure()
        
    }
    @StateObject private var userviewModel = LoginViewModel()
   
    var body: some Scene {
        WindowGroup {
            if userviewModel.isUserLoggedIn {
                LostPlaceTabView()
            }else{
                LoginView()
            }
        }
        .environmentObject(userviewModel)
        
    }
}
