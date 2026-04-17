import Foundation

class CodexConfigManager {
    static let shared = CodexConfigManager()
    
    private let authPath = FileManager.default.homeDirectoryForCurrentUser
        .appendingPathComponent(".codex/auth.json")
    private let configPath = FileManager.default.homeDirectoryForCurrentUser
        .appendingPathComponent(".codex/config.toml")
    
    func apply(config: CodexConfig) -> String? {
        do {
            let auth: [String: String] = ["OPENAI_API_KEY": config.apiKey]
            let authData = try JSONSerialization.data(withJSONObject: auth, options: .sortedKeys)
            try authData.write(to: authPath, options: .atomic)
        } catch {
            return "Failed to write auth.json: \(error.localizedDescription)"
        }
        
        do {
            guard FileManager.default.fileExists(atPath: configPath.path) else {
                return "config.toml not found at ~/.codex/config.toml"
            }
            var content = try String(contentsOf: configPath, encoding: .utf8)
            let pattern = #"base_url\s*=\s*"[^"]*""#
            content = content.replacingOccurrences(
                of: pattern,
                with: "base_url = \"\(config.baseURL)\"",
                options: .regularExpression,
                range: nil
            )
            try content.write(to: configPath, atomically: true, encoding: .utf8)
        } catch {
            return "Failed to update config.toml: \(error.localizedDescription)"
        }
        
        return nil
    }
}
