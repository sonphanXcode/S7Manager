import Testing
@testable import iOS

@MainActor
struct NavigationRouterTests {

    @Test func pushAppendsRoute() {
        let router = AppNavigationRouter()
        router.push(.dashboard(userId: "user-1"))
        #expect(router.path == [.dashboard(userId: "user-1")])
    }

    @Test func popRemovesLastRoute() {
        let router = AppNavigationRouter()
        router.push(.dashboard(userId: "a"))
        router.push(.dashboard(userId: "b"))
        router.pop()
        #expect(router.path == [.dashboard(userId: "a")])
    }

    @Test func popToRootClearsPath() {
        let router = AppNavigationRouter()
        router.push(.dashboard(userId: "a"))
        router.popToRoot()
        #expect(router.path.isEmpty)
    }

    @Test func replacePathSetsStack() {
        let router = AppNavigationRouter()
        router.replacePath(with: [.dashboard(userId: "x")])
        #expect(router.path == [.dashboard(userId: "x")])
    }
}
