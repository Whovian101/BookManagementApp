
import SwiftUI

struct StarRatingView: View {
    @Binding var rating: Int
    var max: Int = 5
    var editable: Bool = false
    var size: CGFloat = 18
    var color: Color = .yellow

    var body: some View {
        HStack(spacing: 4) {
            ForEach(1...max, id: \.self) { star in
                Image(systemName: star <= rating ? "star.fill" : "star")
                    .foregroundStyle(color)
                    .font(.system(size: size))
                    .onTapGesture {
                        guard editable else { return }
                        rating = star
                    }
            }
        }
        .accessibilityLabel("\(rating) out of \(max) stars")
    }
}
