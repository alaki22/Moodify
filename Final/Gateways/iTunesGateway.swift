//
//  iTunesGateway.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//


import SwiftUI

struct iTunesResponse: Codable {
    let results: [Song]
}

protocol iTunesGateway {
    func fetchSongs(for term: String) async throws -> [Song]
}

final class iTunesGatewayImpl: iTunesGateway {
    private let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func fetchSongs(for term: String) async throws -> [Song] {
        guard let encodedTerm = term.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
              let url = URL(string: "https://itunes.apple.com/search?term=\(encodedTerm)&entity=song&limit=25") else {
            throw iTunesError.invalidURL
        }

        let (data, response) = try await session.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw iTunesError.networkError
        }
        
        do {
            let response = try JSONDecoder().decode(iTunesResponse.self, from: data)
            return response.results
        } catch {
            throw iTunesError.decodingError
        }
    }
}

enum iTunesError: Error, LocalizedError {
    case invalidURL
    case networkError
    case decodingError
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError:
            return "Network error occurred"
        case .decodingError:
            return "Failed to decode response"
        }
    }
}
