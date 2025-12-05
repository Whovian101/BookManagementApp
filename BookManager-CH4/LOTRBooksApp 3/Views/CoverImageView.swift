
import SwiftUI

struct CoverImageView: View {
    let coverImageName: String
    let coverImageData: Data?
    var width: CGFloat? = nil
    var height: CGFloat? = nil
    var cornerRadius: CGFloat = 8

    var body: some View {
        Group {
            if let data = coverImageData,
               let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
            } else {
                Image(coverImageName.isEmpty ? "lotr_fellowship" : coverImageName)
                    .resizable()
                    .scaledToFill()
            }
        }
        .frame(width: width, height: height)
        .clipped()
        .cornerRadius(cornerRadius)
        .shadow(radius: 2)
    }
}
