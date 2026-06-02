//
//  AppRoute.swift
//  iOS
//

import Foundation

/// Type-safe navigation destinations. Add associated values when a screen needs input.
enum AppRoute: Hashable {
    case dashboard(userId: String)
}
