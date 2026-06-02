//
//  RoutingEnvironment.swift
//  iOS
//

import SwiftUI

private struct RoutingKey: EnvironmentKey {
    static let defaultValue: Routing? = nil
}

extension EnvironmentValues {
    var routing: Routing? {
        get { self[RoutingKey.self] }
        set { self[RoutingKey.self] = newValue }
    }
}

extension View {
    func routing(_ router: Routing) -> some View {
        environment(\.routing, router)
    }
}
