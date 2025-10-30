//
//  AppDependencies.swift
//  Final
//
//  Created by Ana Lakirbaia on 26.07.25.
//

final class AppDependencies {
    static let shared = AppDependencies()
    
    lazy var service: iTunesGateway = iTunesGatewayImpl()
    
    lazy var fetchSongsUseCase: FetchSongsUseCase = FetchSongsUseCaseImpl(service: self.service)
    
    lazy var playerManager: PlayerManager = PlayerManager()
    
    private init() {}
}
