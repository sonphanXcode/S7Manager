//
//  Routing.swift
//  iOS
//

import Foundation

@MainActor
protocol Routing: AnyObject {
    func push(_ route: AppRoute)
    func pop()
    func popToRoot()
    func replacePath(with routes: [AppRoute])
}
