//
//  RecentExpenses.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct RecentExpenses: View {

    @EnvironmentObject var vm: ExpenseViewModel

    var body: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("Recent Transactions")
                .font(.headline)

            if vm.expenses.isEmpty {

                Text("No transactions yet")
                    .foregroundColor(.gray)
                    .padding()

            } else {

                ForEach(vm.expenses) { expense in

                    HStack {

                        Circle()
                            .fill(Color.blue.opacity(0.2))
                            .frame(width: 40, height: 40)
                            .overlay(
                                Image(systemName: "creditcard.fill")
                            )

                        VStack(alignment: .leading) {

                            Text(expense.title)
                                .font(.headline)

                            Text(expense.category)
                                .font(.caption)
                                .foregroundColor(.gray)

                        }

                        Spacer()

                        Text("₹\(expense.amount, specifier: "%.0f")")
                            .foregroundColor(.red)
                            .fontWeight(.semibold)

                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(15)

                }

            }

        }

    }

}
