//
//  WelcomeView.swift
//  iOS
//
//  Created by sp7 on 30/5/26.
//

import SwiftUI

struct WelcomeView: View {
    private let viewModel: WelcomeViewModel
    @Environment(\.routing) private var routing

    init(viewModel: WelcomeViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        VStack {
            Text("Welcome View")
            Spacer()
            Text("Welcome to S7Manager App")
            Spacer()
            Button("Go to Dashboard") {
                routing?.push(viewModel.dashboardRoute())
            }
        }
    }
}

#if DEBUG
struct WelcomeView_Previews: PreviewProvider {
    static var previews: some View {
        AppPreviewHost {
            WelcomeView(viewModel: AppDependencies.preview.makeWelcomeViewModel())
        }
    }
}
#endif
