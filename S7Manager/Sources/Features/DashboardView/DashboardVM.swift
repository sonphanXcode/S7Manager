//
//  DashboardVM.swift
//  iOS
//
//  Created by sp7 on 1/6/26.
//

import Foundation

class DashboardVM: ObservableObject {
    var userId: String
    
    init(userId: String) {
        self.userId = userId
    }
}
