//
//  AppNavigationRouter.swift
//  iOS
//

import Combine
import SwiftUI

@MainActor
final class AppNavigationRouter: ObservableObject, Routing {
    @Published var path: [AppRoute] = []

    func push(_ route: AppRoute) {
        path.append(route)
    }

    func pop() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeAll()
    }

    func replacePath(with routes: [AppRoute]) {
        path = routes
    }
}

#if DEBUG
extension AppNavigationRouter {
    static let preview = AppNavigationRouter()
}
#endif
