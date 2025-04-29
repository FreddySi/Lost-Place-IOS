//
//  SettingsView.swift
//  Lost Places
//
//  Created by Frederik Simons on 29.04.25.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("mapType") private var mapType: Int = 0
    private let types = ["Standard", "Satellite", "Hybrid"]
    
    var body: some View {
        Form {
            Picker("Kartentyp", selection: $mapType) {
                ForEach(0..<types.count, id: \ .self) { idx in
                    Text(types[idx])
                }
            }
        }
    }
}


#Preview {
    SettingsView()
}
