//
//  AppDependencies.swift
//  iOS
//

import Foundation

@MainActor
struct AppDependencies {
    private let network = Network()

    func makeWelcomeRepository() -> WelcomeRepositoryImpProtocol {
        WelcomeRepositoryImp(network: network)
    }

    func makeWelcomeViewModel() -> WelcomeViewModel {
        WelcomeViewModel(welcomeRepository: makeWelcomeRepository())
    }

    func makeDashboardViewModel(userId: String) -> DashboardVM {
        DashboardVM(userId: userId)
    }
}

#if DEBUG
extension AppDependencies {
    static let preview = AppDependencies()
}
#endif
