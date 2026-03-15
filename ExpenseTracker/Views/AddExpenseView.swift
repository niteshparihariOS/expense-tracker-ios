//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct AddExpenseView: View {

    @EnvironmentObject var vm: ExpenseViewModel

    @State private var title = ""
    @State private var amount = ""
    @State private var category = "Food"

    let categories = [
        "Food",
        "Travel",
        "Shopping",
        "Bills",
        "Entertainment"
    ]

    var body: some View {

        NavigationView {

            ZStack {

                // Same Gradient Background as Dashboard
                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.4),
                        Color.purple.opacity(0.4)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack {

                    Spacer()

                    // Glass Card Form
                    VStack(spacing: 20) {

                        Text("Add Expense")
                            .font(.title2)
                            .fontWeight(.bold)

                        // Title Input
                        VStack(alignment: .leading) {

                            Text("Title")
                                .font(.caption)

                            TextField("e.g. Groceries", text: $title)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(12)

                        }

                        // Amount Input
                        VStack(alignment: .leading) {

                            Text("Amount")
                                .font(.caption)

                            TextField("₹ Amount", text: $amount)
                                .keyboardType(.decimalPad)
                                .padding()
                                .background(.ultraThinMaterial)
                                .cornerRadius(12)

                        }

                        // Category Picker
                        VStack(alignment: .leading) {

                            Text("Category")
                                .font(.caption)

                            Picker("Category", selection: $category) {

                                ForEach(categories, id: \.self) { item in
                                    Text(item)
                                }

                            }
                            .pickerStyle(.menu)
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(12)
                            

                        }

                        // Add Button
                        Button {

                            if let amt = Double(amount) {

                                vm.addExpense(
                                    title: title,
                                    amount: amt,
                                    category: category
                                )

                                title = ""
                                amount = ""
                                category = "Food"
                            }

                        } label: {

                            Text("Add Expense")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    LinearGradient(
                                        colors: [
                                            Color.blue,
                                            Color.purple
                                        ],
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .cornerRadius(12)

                        }

                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .cornerRadius(25)
                    .padding(.horizontal)

                    Spacer()

                }

            }
            .navigationTitle("Add Expense")

        }

    }

}

#Preview {

    AddExpenseView()
        .environmentObject(ExpenseViewModel())

}
