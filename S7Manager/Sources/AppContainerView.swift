import SwiftUI

public struct AppContainerView: View {
    @StateObject private var router = AppNavigationRouter()
    private let dependencies = AppDependencies()

    public init() {}

    public var body: some View {
        let factory = RouteViewFactory(dependencies: dependencies)

        NavigationStack(path: $router.path) {
            WelcomeView(viewModel: dependencies.makeWelcomeViewModel())
                .routing(router)
                .navigationDestination(for: AppRoute.self) { route in
                    factory.view(for: route)
                }
        }
    }
}
