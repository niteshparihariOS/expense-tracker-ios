//
//  CategoryCard.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct CategoryCard: View {

    let icon: String
    let name: String

    var body: some View {

        VStack(spacing: 10) {

            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)

            Text(name)
                .font(.caption)
                .foregroundColor(.white)

        }
        .frame(width: 90, height: 90)
        .background(
            LinearGradient(
                colors: [.blue, .purple],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(18)

    }

}
