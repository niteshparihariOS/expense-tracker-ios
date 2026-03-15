//
//  FloatingAddButton.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//

import SwiftUI

struct FloatingAddButton: View {

    var action: () -> Void

    var body: some View {

        Button(action: {

            action()

        }) {

            Image(systemName: "plus")
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 60, height: 60)
                .background(
                    LinearGradient(
                        colors: [
                            Color.blue,
                            Color.purple
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .clipShape(Circle())
                .shadow(radius: 10)

        }

    }
}

#Preview {
    FloatingAddButton {
        print("Tapped")
    }
}
