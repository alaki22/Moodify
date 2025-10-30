//
//  FetchSongsUseCase.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

import SwiftUI

protocol FetchSongsUseCase {
    func execute(for mood: Mood) async throws -> [Song]
}

final class FetchSongsUseCaseImpl: FetchSongsUseCase{
    private let service: iTunesGateway

    init(service: iTunesGateway = iTunesGatewayImpl()) {
        self.service = service
    }

    func execute(for mood: Mood) async throws -> [Song] {
        return try await service.fetchSongs(for: mood.term)
    }
}
