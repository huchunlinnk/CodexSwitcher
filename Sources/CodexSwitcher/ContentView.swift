import SwiftUI

struct ContentView: View {
    @StateObject private var store = ConfigStore()
    @State private var editingConfig: CodexConfig? = nil
    @State private var showAddSheet = false
    @State private var errorMessage: String? = nil
    @State private var showError = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            header
            
            Divider()
            
            if store.configs.isEmpty {
                emptyState
            } else {
                List(store.configs) { config in
                    ConfigRow(config: config, isActive: store.activeConfigId == config.id) {
                        apply(config)
                    }
                    .contextMenu {
                        Button("Edit") { editingConfig = config }
                        Divider()
                        Button("Delete") { store.delete(config: config) }
                    }
                }
                .listStyle(.plain)
            }
            
            Divider()
            
            HStack {
                Button(action: { showAddSheet = true }) {
                    Image(systemName: "plus")
                }
                .buttonStyle(.borderless)
                
                Spacer()
            }
            .padding(8)
        }
        .frame(width: 320, height: 240)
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
    
    private var header: some View {
        HStack {
            Text("CodexSwitcher")
                .font(.headline)
            Spacer()
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
    }
    
    private var emptyState: some View {
        VStack(spacing: 8) {
            Text("No configurations")
                .foregroundStyle(.secondary)
            Button("Add your first config") {
                showAddSheet = true
            }
        }
        .frame(maxWidth: .infinity, minHeight: 120)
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

struct ConfigRow: View {
    let config: CodexConfig
    let isActive: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text(config.name)
                        .fontWeight(.medium)
                    Text(config.baseURL)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
                Spacer()
                if isActive {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.blue)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .padding(.vertical, 4)
    }
}
