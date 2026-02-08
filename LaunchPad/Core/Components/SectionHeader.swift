import SwiftUI

struct SectionHeader: View {
    let title: String
    let icon: String
    var action: (() -> Void)? = nil

    var body: some View {
        HStack {
            Label(title, systemImage: icon)
                .font(Theme.headlineFont)
                .foregroundStyle(.white)

            Spacer()

            if let action {
                Button("See All", action: action)
                    .font(Theme.captionFont)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
