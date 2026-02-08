import SwiftUI
import SwiftData

struct AddAppSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @State private var name = ""
    @State private var urlString = "https://"
    @State private var iconName = "server.rack"
    @State private var category: AppCategory = .utility
    @State private var selectedPhases: Set<TimePhase> = Set(TimePhase.allCases)
    @State private var showIconPicker = false

    var editingApp: HomelabApp? = nil

    private var isValid: Bool {
        !name.trimmed.isEmpty && URL(string: urlString) != nil && !selectedPhases.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("App Details") {
                    TextField("Name", text: $name)
                        #if !os(macOS)
                        .textInputAutocapitalization(.words)
                        #endif

                    TextField("URL", text: $urlString)
                        #if !os(macOS)
                        .textInputAutocapitalization(.never)
                        .keyboardType(.URL)
                        #endif
                }

                Section("Icon") {
                    Button {
                        showIconPicker = true
                    } label: {
                        HStack {
                            Image(systemName: iconName)
                                .font(.title2)
                                .frame(width: 40, height: 40)
                                .background(Color.accentColor.opacity(0.15))
                                .clipShape(RoundedRectangle(cornerRadius: 8))

                            Text("Choose Icon")
                                .foregroundStyle(.primary)

                            Spacer()

                            Image(systemName: "chevron.right")
                                .foregroundStyle(.secondary)
                        }
                    }
                    .buttonStyle(.plain)
                }

                Section("Category") {
                    Picker("Category", selection: $category) {
                        ForEach(AppCategory.allCases) { cat in
                            Label(cat.displayName, systemImage: cat.iconName)
                                .tag(cat)
                        }
                    }
                }

                Section("Show During") {
                    ForEach(TimePhase.allCases) { phase in
                        Toggle(isOn: Binding(
                            get: { selectedPhases.contains(phase) },
                            set: { isOn in
                                if isOn {
                                    selectedPhases.insert(phase)
                                } else {
                                    selectedPhases.remove(phase)
                                }
                            }
                        )) {
                            Label(phase.greeting, systemImage: phase.iconName)
                        }
                    }
                }

                Section {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Common Homelab Apps")
                            .font(Theme.captionFont)
                            .foregroundStyle(.secondary)

                        Button("Portainer") { prefill("Portainer", "https://portainer.local:9443", "cpu", .monitoring) }
                        Button("Proxmox") { prefill("Proxmox", "https://proxmox.local:8006", "server.rack", .monitoring) }
                        Button("Home Assistant") { prefill("Home Assistant", "http://homeassistant.local:8123", "homekit", .automation) }
                        Button("Plex") { prefill("Plex", "http://plex.local:32400", "play.rectangle.fill", .media) }
                        Button("Jellyfin") { prefill("Jellyfin", "http://jellyfin.local:8096", "film", .media) }
                        Button("Grafana") { prefill("Grafana", "http://grafana.local:3000", "chart.line.uptrend.xyaxis", .monitoring) }
                        Button("Pi-hole") { prefill("Pi-hole", "http://pihole.local/admin", "shield.checkered", .networking) }
                        Button("Nginx Proxy Manager") { prefill("Nginx PM", "http://npm.local:81", "network", .networking) }
                    }
                }
            }
            .navigationTitle(editingApp != nil ? "Edit App" : "Add App")
            #if !os(macOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(editingApp != nil ? "Save" : "Add") {
                        save()
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
            .sheet(isPresented: $showIconPicker) {
                IconPickerView(selectedIcon: $iconName)
            }
            .onAppear {
                if let app = editingApp {
                    name = app.name
                    urlString = app.urlString
                    iconName = app.iconName
                    category = app.category
                    selectedPhases = app.displayPhases
                }
            }
        }
    }

    private func prefill(_ n: String, _ u: String, _ i: String, _ c: AppCategory) {
        name = n
        urlString = u
        iconName = i
        category = c
    }

    private func save() {
        if let app = editingApp {
            app.name = name.trimmed
            app.urlString = urlString.trimmed
            app.iconName = iconName
            app.category = category
            app.displayPhases = selectedPhases
        } else {
            let app = HomelabApp(
                name: name.trimmed,
                urlString: urlString.trimmed,
                iconName: iconName,
                category: category,
                displayPhases: selectedPhases
            )
            modelContext.insert(app)
        }
    }
}
