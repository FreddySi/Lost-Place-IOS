//
//  WEView.swift
//  Lost Places
//
//  Created by Frederik Simons on 04.06.25.
//

import SwiftUI
import WebKit

// MARK: - WebView für Google Maps
struct WebView: UIViewRepresentable {
    let url: URL

    func makeUIView(context: Context) -> WKWebView {
        return WKWebView()
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.load(URLRequest(url: url))
    }
}

//#Preview {
//    WebView()
//}
