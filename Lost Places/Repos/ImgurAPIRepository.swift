//
//  ImgurAPIRepository.swift
//  Lost Places
//
//  Created by Frederik Simons on 05.05.25.
//

import Foundation

class ImgurAPIRepository {
    func uploadImage(_ data: Data) async throws -> ImgurUploadResponse {
        let header = [
            "Authorization": "Client-ID MEINE-CLIENT-ID", // TODO: in ApiKey-Datei auslagern
            "Content-Type": "application/json"
        ]

        let body = try JSONSerialization.data(withJSONObject: [
            "image": data.base64EncodedString(),
            "type": "base64"
        ])

        guard let url = URL(string: "https://api.imgur.com/3/image") else {
            throw HTTPError.invalidUrl
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = "POST"
        urlRequest.httpBody = body
        urlRequest.allHTTPHeaderFields = header

        let (data, _) = try await URLSession.shared.data(for: urlRequest)

        print(String(data: data, encoding: .utf8))

        return try JSONDecoder().decode(ImgurUploadResponse.self, from: data)
    }
}
