//
//  WelcomeRepositoryImp.swift
//  iOS
//
//  Created by sp7 on 31/5/26.
//

import Foundation

protocol WelcomeRepositoryImpProtocol {
    var network: Network { get }
    var userId: String { get }
    func getUserProfile()
}

struct WelcomeRepositoryImp: WelcomeRepositoryImpProtocol {
    var network: Network
    let userId: String

    init(network: Network, userId: String = "mock123") {
        self.network = network
        self.userId = userId
    }

    func getUserProfile() {
        _ = URL(string: "mock.url.com/user")
        network.postAsync()
    }
}
