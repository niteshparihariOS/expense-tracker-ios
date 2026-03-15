//
//  ExpenseViewModel.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import Foundation
import Combine

class ExpenseViewModel: ObservableObject {

    @Published var expenses: [Expense] = []

    func addExpense(title: String, amount: Double, category: String) {

        let expense = Expense(
            title: title,
            amount: amount,
            category: category,
            date: Date()
        )

        expenses.append(expense)
    }

}
