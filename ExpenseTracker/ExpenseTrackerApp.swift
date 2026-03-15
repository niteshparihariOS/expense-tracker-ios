//
//  ExpenseTrackerApp.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

@main
struct ExpenseTrackerApp: App {

    @StateObject var viewModel = ExpenseViewModel()

    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environmentObject(viewModel)
        }
    }
}

