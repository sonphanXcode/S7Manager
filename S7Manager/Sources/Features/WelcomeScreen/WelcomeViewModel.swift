//
//  WelcomeViewModel.swift
//  iOS
//
//  Created by sp7 on 30/5/26.
//

import Foundation

protocol WelcomeViewModelProtocol {
    var welcomeRepository: WelcomeRepositoryImpProtocol { get }

    func getUserProfile()
    func dashboardRoute() -> AppRoute
}

class WelcomeViewModel: ObservableObject, WelcomeViewModelProtocol {
    var welcomeRepository: WelcomeRepositoryImpProtocol
    
    init(welcomeRepository: WelcomeRepositoryImpProtocol) {
        self.welcomeRepository = welcomeRepository
    }
    
    func getUserProfile() {
        welcomeRepository.getUserProfile()
    }

    func dashboardRoute() -> AppRoute {
        .dashboard(userId: welcomeRepository.userId)
    }
}
