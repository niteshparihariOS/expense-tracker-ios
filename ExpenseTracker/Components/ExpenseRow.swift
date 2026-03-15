//
//  ExpenseRow.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct ExpenseRow: View {

    let expense: Expense

    var body: some View {

        HStack {

            Image(systemName: "creditcard")

            VStack(alignment: .leading) {

                Text(expense.title)

                Text(expense.category)
                    .font(.caption)
                    .foregroundColor(.gray)

            }

            Spacer()

            Text("₹ \(expense.amount)")
                .foregroundColor(.red)

        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(12)

    }

}
