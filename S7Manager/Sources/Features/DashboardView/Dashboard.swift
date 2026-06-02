//
//  Dashboard.swift
//  iOS
//
//  Created by sp7 on 1/6/26.
//

import SwiftUI

struct Dashboard: View {
    
    private var viewModel: DashboardVM
    
    init(viewModel: DashboardVM) {
        self.viewModel = viewModel
    }
    
    var body: some View {
        Text("Dashboard")
    }
}

#if DEBUG
struct Dashboard_Previews: PreviewProvider {
    static var previews: some View {
        Dashboard(viewModel: DashboardVM(userId: "123"))
    }
}
#endif
