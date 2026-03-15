//
//  AnalyticsView.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI
import Charts

struct ExpenseCategory: Identifiable {

    let id = UUID()
    let category: String
    let amount: Double
}

struct AnalyticsView: View {

    let data = [
        ExpenseCategory(category: "Food", amount: 4000),
        ExpenseCategory(category: "Travel", amount: 2500),
        ExpenseCategory(category: "Shopping", amount: 3500),
        ExpenseCategory(category: "Bills", amount: 2000)
    ]

    var body: some View {

        VStack {

            Text("Spending Analytics")
                .font(.title)
                .padding()

            Chart(data) { item in

                BarMark(
                    x: .value("Category", item.category),
                    y: .value("Amount", item.amount)
                )

            }
            .frame(height: 300)
            .padding()

        }

    }

}
