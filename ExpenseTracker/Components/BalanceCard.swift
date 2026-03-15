import SwiftUI

struct BalanceCard: View {

    var body: some View {

        ZStack {

            // Glass Background
            RoundedRectangle(cornerRadius: 25)
                .fill(.ultraThinMaterial)
                .background(
                    LinearGradient(
                        colors: [
                            Color.blue.opacity(0.4),
                            Color.purple.opacity(0.4)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                    .clipShape(
                        RoundedRectangle(cornerRadius: 25)
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 25)
                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                )

            VStack(alignment: .leading, spacing: 12) {

                Text("Total Balance")
                    .font(.headline)
                    .foregroundColor(.white)

                Text("₹ 24,500")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)

                Spacer()

                HStack {

                    Text("Income: ₹40k")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))

                    Spacer()

                    Text("Expense: ₹15.5k")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.9))
                }

            }
            .padding()

        }
        .frame(height: 170)
        .shadow(color: .black.opacity(0.2), radius: 10)

    }

}

#Preview {
    BalanceCard()
        .padding()
        .background(
            LinearGradient(
                colors: [
                    Color.blue.opacity(0.4),
                    Color.purple.opacity(0.4)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
}
