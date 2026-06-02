//
//  AppPreviewHost.swift
//  iOS
//

import SwiftUI

#if DEBUG
/// Wraps previews with the same navigation stack and dependency wiring as the app.
struct AppPreviewHost<Content: View>: View {
    @StateObject private var router = AppNavigationRouter.preview
    private let dependencies = AppDependencies.preview
    @ViewBuilder private let content: () -> Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }

    var body: some View {
        let factory = RouteViewFactory(dependencies: dependencies)
        NavigationStack(path: $router.path) {
            content()
                .routing(router)
                .navigationDestination(for: AppRoute.self) { route in
                    factory.view(for: route)
                }
        }
    }
}
#endif
