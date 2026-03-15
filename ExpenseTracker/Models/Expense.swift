//
//  Expense.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import Foundation

struct Expense: Identifiable {

    let id = UUID()
    let title: String
    let amount: Double
    let category: String
    let date: Date
}
