import SwiftUI

struct DashboardView: View {

    @EnvironmentObject var vm: ExpenseViewModel
    @Binding var selectedTab: Int

    var body: some View {

        NavigationView {

            ZStack {

                LinearGradient(
                    colors: [
                        Color.blue.opacity(0.4),
                        Color.purple.opacity(0.4)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                ScrollView {

                    VStack(spacing: 25) {

                        BalanceCard()

                        SpendingProgressCard()

                        CategoryScrollView()

                        RecentExpenses()

                    }
                    .padding()

                }

                VStack {

                    Spacer()

                    HStack {

                        Spacer()

                        FloatingAddButton {
                            selectedTab = 1
                        }

                    }

                }
                .padding(.trailing, 20)
                .padding(.bottom, 20)

            }
            .navigationTitle("Dashboard")

        }

    }
}

#Preview {

    let vm = ExpenseViewModel()

    vm.expenses = [
        Expense(title: "Groceries", amount: 450, category: "Food", date: Date()),
        Expense(title: "Uber", amount: 220, category: "Travel", date: Date())
    ]

    return DashboardView(selectedTab: .constant(0))
        .environmentObject(vm)
}
