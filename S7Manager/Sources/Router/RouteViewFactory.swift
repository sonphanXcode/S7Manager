//
//  RouteViewFactory.swift
//  iOS
//

import SwiftUI

@MainActor
struct RouteViewFactory {
    let dependencies: AppDependencies

    @ViewBuilder
    func view(for route: AppRoute) -> some View {
        switch route {
        case .dashboard(let userId):
            Dashboard(viewModel: dependencies.makeDashboardViewModel(userId: userId))
        }
    }
}
