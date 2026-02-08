import SwiftUI

struct IconPickerView: View {
    @Binding var selectedIcon: String
    @Environment(\.dismiss) private var dismiss

    private let icons: [String] = [
        // Servers & Networking
        "server.rack", "network", "wifi", "externaldrive.connected.to.line.below",
        "cpu", "memorychip", "desktopcomputer", "display",
        // Media
        "play.rectangle.fill", "film", "music.note", "photo.on.rectangle",
        "tv", "headphones", "gamecontroller.fill", "books.vertical.fill",
        // Security & Privacy
        "lock.shield.fill", "key.fill", "eye.slash.fill", "shield.checkered",
        // Cloud & Storage
        "cloud.fill", "externaldrive.fill", "internaldrive.fill", "doc.fill",
        "folder.fill", "archivebox.fill", "tray.full.fill", "cylinder.split.1x2.fill",
        // Communication
        "envelope.fill", "bubble.left.fill", "phone.fill", "video.fill",
        // Monitoring & Tools
        "chart.line.uptrend.xyaxis", "gauge.with.dots.needle.33percent",
        "wrench.and.screwdriver.fill", "gearshape.fill",
        "terminal.fill", "hammer.fill", "ant.fill", "ladybug.fill",
        // Smart Home
        "homekit", "lightbulb.fill", "fanblades.fill", "camera.fill",
        "lock.fill", "sensor.fill", "drop.fill", "thermometer.medium",
        // Web & Apps
        "globe", "link", "safari.fill", "app.fill",
        "square.grid.2x2.fill", "bookmark.fill", "star.fill", "heart.fill",
        // Downloads & Transfers
        "arrow.down.circle.fill", "arrow.up.circle.fill",
        "arrow.triangle.2.circlepath", "icloud.and.arrow.down.fill",
    ]

    let columns = [
        GridItem(.adaptive(minimum: 50))
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(icons, id: \.self) { icon in
                        Button {
                            selectedIcon = icon
                            dismiss()
                        } label: {
                            Image(systemName: icon)
                                .font(.title2)
                                .frame(width: 50, height: 50)
                                .background(
                                    selectedIcon == icon
                                        ? Color.accentColor.opacity(0.3)
                                        : Color.clear
                                )
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .strokeBorder(
                                            selectedIcon == icon ? Color.accentColor : Color.clear,
                                            lineWidth: 2
                                        )
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .navigationTitle("Choose Icon")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }
}
