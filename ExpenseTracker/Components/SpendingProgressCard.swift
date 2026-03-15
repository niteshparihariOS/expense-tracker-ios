//
//  SpendingProgressCard.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct SpendingProgressCard: View {

    var progress: Double = 0.65

    var body: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("Monthly Budget")
                .font(.headline)

            ProgressView(value: progress)
                .progressViewStyle(.linear)

            HStack {

                Text("₹13,000 spent")
                    .font(.caption)

                Spacer()

                Text("₹20,000 budget")
                    .font(.caption)

            }

        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(20)

    }

}
