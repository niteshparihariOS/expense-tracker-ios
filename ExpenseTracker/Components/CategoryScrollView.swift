//
//  CategoryScrollView.swift
//  ExpenseTracker
//
//  Created by Nitesh Parihar on 14/03/26.
//
import SwiftUI

struct CategoryScrollView: View {

    var body: some View {

        VStack(alignment: .leading) {

            Text("Categories")
                .font(.headline)

            ScrollView(.horizontal, showsIndicators: false) {

                HStack(spacing: 15) {

                    CategoryCard(icon: "fork.knife", name: "Food")
                    CategoryCard(icon: "car.fill", name: "Travel")
                    CategoryCard(icon: "bag.fill", name: "Shopping")
                    CategoryCard(icon: "house.fill", name: "Bills")
                    CategoryCard(icon: "gamecontroller.fill", name: "Fun")

                }

            }

        }

    }

}
