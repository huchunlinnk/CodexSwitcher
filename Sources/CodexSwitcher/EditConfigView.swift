import SwiftUI

struct EditConfigView: View {
    @State var config: CodexConfig
    var onSave: (CodexConfig) -> Void
    
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 16) {
            Form {
                TextField("Name", text: $config.name)
                TextField("Base URL", text: $config.baseURL)
                SecureField("API Key", text: $config.apiKey)
            }
            .frame(width: 360)
            
            HStack {
                Button("Cancel") {
                    dismiss()
                }
                .keyboardShortcut(.cancelAction)
                
                Spacer()
                
                Button("Save") {
                    onSave(config)
                }
                .keyboardShortcut(.defaultAction)
                .disabled(config.name.isEmpty || config.baseURL.isEmpty)
            }
        }
        .padding()
        .frame(width: 400, height: 180)
    }
}
