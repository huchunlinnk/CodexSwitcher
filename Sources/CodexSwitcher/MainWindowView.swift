import SwiftUI

struct MainWindowView: View {
    @EnvironmentObject var store: ConfigStore
    @State private var editingConfig: CodexConfig? = nil
    @State private var showAddSheet = false
    @State private var errorMessage: String? = nil
    @State private var showError = false
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text("CodexSwitcher")
                    .font(.title2.bold())
                Spacer()
                Button(action: { showAddSheet = true }) {
                    Label("Add", systemImage: "plus")
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            
            Divider()
            
            if store.configs.isEmpty {
                Spacer()
                VStack(spacing: 12) {
                    Image(systemName: "doc.text")
                        .font(.system(size: 48))
                        .foregroundStyle(.secondary)
                    Text("No configurations")
                        .font(.headline)
                    Button("Add your first config") {
                        showAddSheet = true
                    }
                }
                Spacer()
            } else {
                List(store.configs) { config in
                    ConfigCard(config: config, isActive: store.activeConfigId == config.id) {
                        apply(config)
                    }
                    .contextMenu {
                        Button("Edit") { editingConfig = config }
                        Divider()
                        Button("Delete", role: .destructive) { store.delete(config: config) }
                    }
                    .listRowInsets(EdgeInsets(top: 6, leading: 12, bottom: 6, trailing: 12))
                }
                .listStyle(.plain)
            }
        }
        .frame(minWidth: 520, minHeight: 360)
        .sheet(item: $editingConfig) { config in
            EditConfigView(config: config) { updated in
                store.update(config: updated)
                editingConfig = nil
            }
        }
        .sheet(isPresented: $showAddSheet) {
            EditConfigView(config: CodexConfig(name: "", baseURL: "", apiKey: "")) { newConfig in
                store.add(config: newConfig)
                showAddSheet = false
            }
        }
        .alert("Error", isPresented: $showError, presenting: errorMessage) { _ in
            Button("OK", role: .cancel) { }
        } message: { msg in
            Text(msg)
        }
    }
    
    private func apply(_ config: CodexConfig) {
        if let error = CodexConfigManager.shared.apply(config: config) {
            errorMessage = error
            showError = true
        } else {
            store.activate(config: config)
        }
    }
}

struct ConfigCard: View {
    let config: CodexConfig
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(config.name)
                        .font(.headline)
                    Text(config.baseURL)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                Spacer()
                if isActive {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.blue)
                        .imageScale(.large)
                }
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
