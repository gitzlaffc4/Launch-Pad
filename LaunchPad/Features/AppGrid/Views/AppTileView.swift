import SwiftUI

struct AppTileView: View {
    let app: HomelabApp
    let accentColor: Color

    var body: some View {
        if let url = app.url {
            Link(destination: url) {
                tileContent
            }
            .buttonStyle(.plain)
        } else {
            tileContent
        }
    }

    private var tileContent: some View {
        VStack(spacing: 10) {
            ZStack {
                RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium)
                    .fill(accentColor.opacity(0.15))
                    .frame(width: 56, height: 56)

                Image(systemName: app.iconName)
                    .font(.title2)
                    .foregroundStyle(accentColor)
            }

            Text(app.name)
                .font(Theme.captionFont)
                .foregroundStyle(.white)
                .lineLimit(2)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(.ultraThinMaterial.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium))
        .overlay(
            RoundedRectangle(cornerRadius: Theme.cornerRadiusMedium)
                .strokeBorder(.white.opacity(0.06), lineWidth: 1)
        )
    }
}
